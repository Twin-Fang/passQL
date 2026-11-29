package com.passql.application.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.passql.ai.dto.AiCommentResponse;
import com.passql.application.service.statsanalysis.StatsAnalysisService;
import com.passql.application.service.statsanalysis.StatsAnalysisService.StatsAnalysisResult;
import com.passql.application.service.statsanalysis.SessionCommentService;
import com.passql.application.service.statsanalysis.SessionCommentService.SessionCommentResult;
import com.passql.submission.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataAccessException;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
// 클래스 단위 트랜잭션 없음: LLM 호출 동안 DB 커넥션을 잡지 않게 (#497)
public class AiCommentService {

    private static final String CACHE_KEY_PREFIX = "ai-comment:";
    /** 세션 단위 캐시 TTL — 결과 화면 확인 시간으로 충분 */
    private static final long CACHE_TTL_HOURS = 2;
    /** 통계 화면 캐시 TTL — 키에 날짜가 있어 하루 넘게 둘 필요 없음 (#699) */
    private static final long STATS_CACHE_TTL_HOURS = 24;
    // 통계 분석 실패(LLM·해석) 응답 캐시 (분): 같은 실패로 진입마다 다시 과금하지 않게
    private static final long STATS_FAILURE_CACHE_TTL_MINUTES = 10;
    // 통계 분석 단일 생성 잠금: {캐시 키}:lock, LLM 응답 시간보다 길게 (초)
    private static final String STATS_GENERATION_LOCK_SUFFIX = ":lock";
    private static final long STATS_GENERATION_LOCK_SECONDS = 60;
    // 다른 요청이 생성 중이면 캐시 대기: 500ms 간격 20회 (최대 10초)
    private static final int STATS_GENERATION_WAIT_ATTEMPTS = 20;
    private static final long STATS_GENERATION_WAIT_MILLISECONDS = 500;
    /** 통계 화면 갱신 단위 (최근 풀이 수 10문제마다 새 코멘트, #699) */
    static final int STATS_REFRESH_SOLVED_COUNT = 10;
    // 통계 분석 응답 형식 버전: 필드·판정 규칙이 바뀌면 올려 예전 캐시를 읽지 않게
    // v3: 점수 올리기 좋은 영역(scoreGainTopics, #1111) + 한 줄 요약 과락 판정 통일 (#1136)
    static final String STATS_ANALYSIS_SCHEMA_VERSION = "v3";
    // 캐시 키 날짜 형식 (yyyy-MM-dd)
    private static final DateTimeFormatter DATE_FORMAT = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    /** 통계 화면 최근 활동 기간 (일) */
    private static final int RECENT_ACTIVITY_DAYS = 7;

    private final SubmissionRepository submissionRepository;
    private final StatsAnalysisService statsAnalysisService;
    private final SessionCommentService sessionCommentService;
    private final RedisTemplate<String, Object> redisTemplate;
    private final ObjectMapper objectMapper;

    /**
     * AI 코멘트 반환.
     * - sessionUuid 있음(결과 화면): 서버 판정 문장 + 놓친 문제 LLM 한 문장 (SessionCommentService, analysis 없음, #862)
     * - sessionUuid 없음(통계 화면): 서버 판정 구조화 분석 + 토픽별 한 문장 (StatsAnalysisService, #861)
     *
     * 캐시 키: ai-comment:{memberUuid}:{sessionUuid} / ai-comment:{memberUuid}:stats:{날짜}:{갱신 구간}
     * 등급 잠금은 컨트롤러 @RequiresProFeature(AI_COMMENT) 에서 (두 형태 모두 프로 전용, #860)
     */
    public AiCommentResponse getAiComment(UUID memberUuid, UUID sessionUuid) {
        // 통계 화면: 같은 날 같은 갱신 구간이면 캐시 재사용 > 풀이마다 LLM 호출하지 않게 (#567, #699)
        String cacheKey = sessionUuid != null
                ? CACHE_KEY_PREFIX + memberUuid + ":" + sessionUuid
                : CACHE_KEY_PREFIX + memberUuid + ":stats:" + toStatsRefreshBucket(LocalDate.now(), countRecentSubmissions(memberUuid));
        AiCommentResponse cached = readCache(cacheKey, memberUuid);
        if (cached != null) {
            return cached;
        }

        if (sessionUuid == null) {
            return generateStatsComment(memberUuid, cacheKey);
        }

        // 결과 화면: 서버 문장은 항상 응답, LLM 실패면 캐시하지 않음 (#862)
        SessionCommentResult sessionResult = sessionCommentService.comment(memberUuid, sessionUuid);
        AiCommentResponse response = new AiCommentResponse(sessionResult.comment(), LocalDateTime.now());
        if (sessionResult.isCacheable()) {
            writeCache(cacheKey, response, Duration.ofHours(CACHE_TTL_HOURS), memberUuid, sessionUuid);
        }
        return response;
    }

    /**
     * 통계 화면 생성: 단일 생성 잠금 > 분석 > 캐시 (성공 24시간, 실패 10분) > 잠금 해제
     * 잠금을 못 얻으면 먼저 시작한 요청의 캐시 대기 > 그래도 없으면 LLM 없이 서버 판정만
     */
    private AiCommentResponse generateStatsComment(UUID memberUuid, String cacheKey) {
        String lockKey = cacheKey + STATS_GENERATION_LOCK_SUFFIX;
        if (!tryAcquireGenerationLock(lockKey)) {
            AiCommentResponse generatedByOtherRequest = waitForCache(cacheKey, memberUuid);
            return generatedByOtherRequest != null
                    ? generatedByOtherRequest
                    : statsAnalysisService.analyzeWithoutInsights(memberUuid).response();
        }
        try {
            StatsAnalysisResult statsResult = statsAnalysisService.analyze(memberUuid);
            Duration cacheTtl = statsResult.isCacheable()
                    ? Duration.ofHours(STATS_CACHE_TTL_HOURS)
                    : Duration.ofMinutes(STATS_FAILURE_CACHE_TTL_MINUTES);
            writeCache(cacheKey, statsResult.response(), cacheTtl, memberUuid, null);
            return statsResult.response();
        } finally {
            releaseGenerationLock(lockKey);
        }
    }

    /** Redis setIfAbsent 잠금 (Redis 장애 시 잠금 없이 생성) */
    private boolean tryAcquireGenerationLock(String lockKey) {
        try {
            return Boolean.TRUE.equals(redisTemplate.opsForValue()
                    .setIfAbsent(lockKey, "1", Duration.ofSeconds(STATS_GENERATION_LOCK_SECONDS)));
        } catch (DataAccessException e) {
            log.warn("[ai comment] generation lock skipped : redis unavailable, cause={}", e.getClass().getSimpleName());
            return true;
        }
    }

    private void releaseGenerationLock(String lockKey) {
        try {
            redisTemplate.delete(lockKey);
        } catch (DataAccessException e) {
            log.warn("[ai comment] generation lock release failed : cause={}", e.getClass().getSimpleName());
        }
    }

    /** 다른 요청의 생성 결과 캐시 대기 (최대 10초, 없으면 null) */
    private AiCommentResponse waitForCache(String cacheKey, UUID memberUuid) {
        for (int attempt = 0; attempt < STATS_GENERATION_WAIT_ATTEMPTS; attempt++) {
            try {
                Thread.sleep(STATS_GENERATION_WAIT_MILLISECONDS);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return null;
            }
            AiCommentResponse cached = readCache(cacheKey, memberUuid);
            if (cached != null) {
                return cached;
            }
        }
        return null;
    }

    private AiCommentResponse readCache(String cacheKey, UUID memberUuid) {
        Object cached = redisTemplate.opsForValue().get(cacheKey);
        if (cached == null) {
            return null;
        }
        try {
            return objectMapper.readValue((String) cached, AiCommentResponse.class);
        } catch (JsonProcessingException e) {
            log.warn("AI comment cache deserialization failed for {}, regenerating", memberUuid, e);
            return null;
        }
    }

    /** 캐시 저장 (결과 화면 2시간, 통계 화면 24시간·실패 10분) */
    private void writeCache(String cacheKey, AiCommentResponse response, Duration cacheTtl, UUID memberUuid, UUID sessionUuid) {
        try {
            String json = objectMapper.writeValueAsString(response);
            redisTemplate.opsForValue().set(cacheKey, json, cacheTtl);
        } catch (JsonProcessingException e) {
            log.warn("Failed to cache AI comment for member={}, session={}", memberUuid, sessionUuid, e);
        }
    }

    /** 최근 7일 제출 수 (통계 캐시 갱신 구간 계산) */
    private long countRecentSubmissions(UUID memberUuid) {
        LocalDateTime since = LocalDateTime.now().minusDays(RECENT_ACTIVITY_DAYS);
        List<Object[]> rows = submissionRepository.findRecentActivityStats(memberUuid.toString(), since);
        // native query는 단일 집계행도 List<Object[]>로 반환되므로 첫 행을 꺼냄
        return rows.isEmpty() || rows.get(0)[0] == null ? 0L : ((Number) rows.get(0)[0]).longValue();
    }

    /**
     * 통계 코멘트 갱신 구간: 날짜 + 분석 형식 버전 + 최근 풀이 수 10문제 단위
     * 예: 23문제 > "2026-10-27:guide-v3-2" (예전 형식 캐시 "analysis-"(#861)·"guide-N"(#862) 와 겹치지 않게)
     */
    static String toStatsRefreshBucket(LocalDate today, long recentCount) {
        return today.format(DATE_FORMAT) + ":guide-" + STATS_ANALYSIS_SCHEMA_VERSION + "-"
                + (recentCount / STATS_REFRESH_SOLVED_COUNT);
    }
}
