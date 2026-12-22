package com.passql.application.service;

import com.passql.meta.service.LockScreenSettingService;
import com.passql.question.dto.LockScreenQuestionResponse;
import com.passql.question.service.QuestionService;
import com.passql.submission.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;

/**
 * 잠금화면 출제 (#990, #1308): 기능 스위치 확인 > 바로 열 수 있는 후보 조회 > [LockScreenQuestionPicker] 로 1개
 * 하루 한도 판정은 하지 않음 (상세 열기 GET /questions/{uuid}·제출이 기존대로 판정)
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class LockScreenQuestionService {

    // 난이도 범위 (1 쉬움 ~ 5 어려움), 값이 없으면 보통까지 (문자열: @RequestParam defaultValue 용, #1308)
    public static final int MIN_DIFFICULTY = 1;
    public static final int MAX_DIFFICULTY = 5;
    public static final int CASUAL_MAX_DIFFICULTY = 3;
    public static final String DEFAULT_MAX_DIFFICULTY = "3";

    private final LockScreenSettingService lockScreenSettingService;
    private final QuestionService questionService;
    private final SubmissionRepository submissionRepository;

    /**
     * 잠금화면 문제 1개 (스위치 꺼짐·후보 없음 > empty)
     * @param isExecutableExcludedByMember 앱 "객관식만" 옵션 (관리자 설정이 실행형을 빼면 요청과 무관하게 제외)
     * @param maxDifficulty 이 난이도 이하만 출제 (null > 보통까지, 1~5 밖은 범위로 보정)
     * @param recentQuestionUuids 기기에서 최근에 보인 문제 (다시 내지 않음)
     */
    public Optional<LockScreenQuestionResponse> findLockScreenQuestion(UUID memberUuid, boolean isExecutableExcludedByMember,
                                                                       Integer maxDifficulty, List<UUID> recentQuestionUuids) {
        if (!lockScreenSettingService.isEnabled()) {
            return Optional.empty();
        }
        boolean isExecutableExcluded = isExecutableExcludedByMember || !lockScreenSettingService.isExecutableIncluded();
        int difficultyLimit = clampDifficulty(maxDifficulty);
        List<UUID> candidates = questionService.findReadyActiveQuestionUuids(isExecutableExcluded, difficultyLimit, false);
        Set<UUID> shortCandidates = new HashSet<>(
                questionService.findReadyActiveQuestionUuids(true, difficultyLimit, true));
        Set<UUID> solved = new HashSet<>(submissionRepository.findAllSubmittedQuestionUuids(memberUuid));
        Set<UUID> recent = recentQuestionUuids == null ? Set.of() : new HashSet<>(recentQuestionUuids);
        return LockScreenQuestionPicker.pick(candidates, shortCandidates, solved, recent, ThreadLocalRandom.current())
                .map(LockScreenQuestionResponse::new);
    }

    // 난이도 상한 보정 (null > 보통까지, 범위 밖 > 1~5)
    private int clampDifficulty(Integer maxDifficulty) {
        if (maxDifficulty == null) {
            return CASUAL_MAX_DIFFICULTY;
        }
        return Math.max(MIN_DIFFICULTY, Math.min(MAX_DIFFICULTY, maxDifficulty));
    }
}
