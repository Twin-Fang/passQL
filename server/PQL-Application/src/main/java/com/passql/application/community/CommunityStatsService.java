package com.passql.application.community;

import com.passql.question.entity.QuestionDiscussionStats;
import com.passql.question.repository.CommunityPostRepository;
import com.passql.question.repository.QuestionDiscussionStatsRepository;
import com.passql.question.repository.QuestionPostAggregate;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * 커뮤니티 집계 작업: 문제별 토론 집계 갱신(5분마다 전체, 글 변경 시 문제 1건), 글 카운터 보정(하루 1회)
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class CommunityStatsService {

    private static final double SECONDS_PER_HOUR = 3600.0;

    private final CommunityPostRepository communityPostRepository;
    private final QuestionDiscussionStatsRepository questionDiscussionStatsRepository;

    /**
     * 5분 집계: 노출 중 글 집계 > 새 문제만 행 생성, 수치가 바뀐 행만 갱신 > 점수 SQL 1회로 일괄 재계산 > 글이 없어진 행 일괄 삭제
     * 시간에 따라 모든 행 점수가 바뀌어도 행마다 UPDATE 하지 않게
     */
    @Transactional
    public int refreshDiscussionStats(LocalDateTime now) {
        List<QuestionPostAggregate> aggregates = communityPostRepository.aggregateVisibleByQuestion();
        Map<UUID, QuestionDiscussionStats> existingByQuestionUuid = questionDiscussionStatsRepository.findAll().stream()
                .collect(Collectors.toMap(QuestionDiscussionStats::getQuestionUuid, Function.identity()));

        List<QuestionDiscussionStats> createdStats = new ArrayList<>();
        Set<UUID> aliveQuestionUuids = new HashSet<>();
        for (QuestionPostAggregate aggregate : aggregates) {
            aliveQuestionUuids.add(aggregate.getQuestionUuid());
            QuestionDiscussionStats existing = existingByQuestionUuid.get(aggregate.getQuestionUuid());
            if (existing == null) {
                createdStats.add(applyAggregate(null, aggregate, now));
            } else {
                // 점수는 아래 SQL 이 다시 계산 > 기존 값 유지 (수치가 같으면 변경 감지로 UPDATE 없음)
                existing.update((int) aggregate.getPostCount(), (int) aggregate.getLikeCount(), existing.getHotScore(),
                        aggregate.getLastPostedAt());
            }
        }
        questionDiscussionStatsRepository.saveAll(createdStats);
        questionDiscussionStatsRepository.recalculateAllHotScores(now, CommunityHotScore.POST_WEIGHT,
                CommunityHotScore.DECAY_BASE_HOURS, CommunityHotScore.DECAY_EXPONENT);

        List<UUID> staleQuestionUuids = existingByQuestionUuid.keySet().stream()
                .filter(questionUuid -> !aliveQuestionUuids.contains(questionUuid)).toList();
        if (!staleQuestionUuids.isEmpty()) {
            questionDiscussionStatsRepository.deleteAllByIdInBatch(staleQuestionUuids);
        }
        return aggregates.size();
    }

    /**
     * 문제 1건 즉시 갱신 (글 작성·삭제·숨김·복원 커밋 직후, #739): 노출 중 글 있으면 집계 행 생성·갱신, 없으면 삭제
     * 원래 트랜잭션은 커밋된 뒤라 새 트랜잭션으로 실행
     */
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void refreshQuestionStats(UUID questionUuid, LocalDateTime now) {
        Optional<QuestionPostAggregate> aggregate = communityPostRepository.aggregateVisibleOfQuestion(questionUuid);
        QuestionDiscussionStats existing = questionDiscussionStatsRepository.findById(questionUuid).orElse(null);
        if (aggregate.isEmpty()) {
            if (existing != null) {
                questionDiscussionStatsRepository.delete(existing);
            }
            return;
        }
        questionDiscussionStatsRepository.save(applyAggregate(existing, aggregate.get(), now));
    }

    /** 집계 > 점수 계산 > 집계 행 생성 또는 갱신 (5분 집계·즉시 갱신 공용) */
    private QuestionDiscussionStats applyAggregate(QuestionDiscussionStats existing, QuestionPostAggregate aggregate,
                                                   LocalDateTime now) {
        double hoursSinceLastActivity = Duration.between(aggregate.getLastPostedAt(), now).toSeconds() / SECONDS_PER_HOUR;
        double hotScore = CommunityHotScore.calculate(aggregate.getPostCount(), aggregate.getLikeCount(), hoursSinceLastActivity);
        if (existing == null) {
            return QuestionDiscussionStats.of(aggregate.getQuestionUuid(), (int) aggregate.getPostCount(),
                    (int) aggregate.getLikeCount(), hotScore, aggregate.getLastPostedAt());
        }
        existing.update((int) aggregate.getPostCount(), (int) aggregate.getLikeCount(), hotScore, aggregate.getLastPostedAt());
        return existing;
    }

    /** 좋아요·신고 수를 실제 행 수로 보정 (원자 갱신이 어긋났을 때 대비) */
    @Transactional
    public void reconcilePostCounters() {
        int likeFixed = communityPostRepository.reconcileLikeCounts();
        int reportFixed = communityPostRepository.reconcileReportCounts();
        if (likeFixed > 0 || reportFixed > 0) {
            log.warn("[community] counters reconciled : likeFixed={}, reportFixed={}", likeFixed, reportFixed);
        }
    }
}
