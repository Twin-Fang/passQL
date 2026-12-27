package com.passql.submission.service;

import java.util.Optional;
import java.util.Objects;
import java.util.HashMap;
import java.time.Duration;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.MemberActivityLogger;
import com.passql.question.constant.ChoiceKind;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.dto.ExecuteResult;
import com.passql.question.dto.SubmitResult;
import com.passql.question.dto.explanation.ChoiceExplanation;
import com.passql.question.entity.Question;
import com.passql.question.entity.QuestionChoiceSet;
import com.passql.question.entity.QuestionChoiceSetItem;
import com.passql.question.repository.QuestionChoiceSetItemRepository;
import com.passql.question.repository.QuestionChoiceSetRepository;
import com.passql.question.repository.QuestionRepository;
import com.passql.question.service.ChoiceExplanationComposer;
import com.passql.question.service.CachedSandboxExecutor;
import com.passql.submission.dto.MonitorStats;
import com.passql.submission.entity.ExecutionLog;
import com.passql.submission.entity.Submission;
import com.passql.submission.repository.ExecutionLogRepository;
import com.passql.submission.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class SubmissionService {
    // 이 시간 안의 같은 제출은 기록 1개 (앱 대기 25초 + 다시 누르는 시간)
    private static final Duration REPEAT_WINDOW = Duration.ofMinutes(2);
    private static final ExecuteResult EXECUTION_UNAVAILABLE = new ExecuteResult("ERROR", List.of(), List.of(), 0, 0,
            "실행 실패", "SQL 실행 환경에 일시적인 문제가 있어요. 채점 결과는 저장됐어요.");
    private final SubmissionRepository submissionRepository;
    private final QuestionChoiceSetRepository choiceSetRepository;
    private final QuestionChoiceSetItemRepository choiceSetItemRepository;
    private final QuestionRepository questionRepository;
    private final ExecutionLogRepository executionLogRepository;
    private final CachedSandboxExecutor cachedSandboxExecutor;
    private final TransactionTemplate transactionTemplate;
    private final MemberProgressCache memberProgressCache;

    /**
     * 답안 제출: 제출 확인·채점·기록 저장(짧은 트랜잭션) > 실행형이면 양쪽 SQL 실행 비교(트랜잭션 밖) > 결과
     * 샌드박스 실행이 수 초 걸려도 메인 DB 커넥션을 잡지 않게 나눈다 (#497)
     *
     * @param shouldRunSandbox 실행 결과를 볼 수 있는 회원만 true (무료는 응답에서 빠질 결과라 실행 생략, SQL 본문은 유지, #879)
     * @param admissionCheck   기록 트랜잭션 첫 단계 확인 (하루 문제 수 판정을 기록과 원자적으로, #867)
     */
    @Transactional(propagation = Propagation.NOT_SUPPORTED)
    public SubmitResult submit(UUID memberUuid, UUID questionUuid, UUID choiceSetId, String selectedChoiceKey, UUID sessionUuid,
                               boolean shouldRunSandbox, SubmissionAdmissionCheck admissionCheck) {
        GradedSubmission graded = transactionTemplate.execute(status -> {
            admissionCheck.checkWithinRecordTransaction();
            return gradeAndRecord(memberUuid, questionUuid, choiceSetId, selectedChoiceKey, sessionUuid);
        });
        QuestionChoiceSetItem selected = graded.selected();
        QuestionChoiceSetItem correct = graded.correct();
        boolean isCorrect = graded.isCorrect();
        Submission submission = graded.submission();

        // 6. EXECUTABLE 문제: 양쪽 SQL 실행 결과 비교
        ExecuteResult selectedResult = null;
        ExecuteResult correctResult = null;
        String correctSql = null;
        String selectedSql = null;

        Question question = questionRepository.findById(questionUuid).orElse(null);
        if (question != null && question.getExecutionMode() == ExecutionMode.EXECUTABLE) {
            // SQL 보기만 실행 (결과표 TEXT 보기는 SQL 이 아니라 실행하면 문법 오류)
            selectedSql = sqlBodyOrNull(selected);
            // 결과 표 보기 정답은 문제의 정답 SQL (직접 실행해보기 시작 SQL, 정답 결과 표시) (#828)
            correctSql = correctSqlOrNull(question, correct);

            if (shouldRunSandbox) {
                // 결과 캐시 우선, 빠진 SQL만 영구 DB 또는 임시 DB 1회에서 실행 (#727)
                Map<String, ExecuteResult> resultBySql = executeForResult(question, selectedSql, correctSql);
                selectedResult = selectedSql != null ? resultBySql.get(selectedSql) : null;
                correctResult = correctSql != null ? resultBySql.get(correctSql) : null;
            }
        }

        // 7. AI 코멘트 캐시: 세션 단위(ai-comment:{memberUuid}:{sessionUuid})로 전환됨.
        //    새 세션 시작 시 새 sessionUuid로 요청이 오므로 별도 evict 불필요.

        // 세트 구조화 해설 저장본 > 고른 보기 기준 해설 (없으면 null, 화면이 조회 API 로 받음)
        ChoiceExplanation structuredExplanation =
                ChoiceExplanationComposer.composeOrNull(graded.choiceSet().getExplanationJson(), selectedChoiceKey);

        if (!graded.isRepeat()) {
            MemberActivityLogger.recordAnswerSubmitted(memberUuid, questionUuid, isCorrect);
        }
        return new SubmitResult(
                isCorrect,
                correct != null ? correct.getChoiceKey() : null,
                selected.getRationale(),
                selectedResult,
                correctResult,
                correctSql,
                selectedSql,
                // 저장된 제출 UUID — 프론트 신고 기능에서 submissionUuid 식별에 사용
                submission.getSubmissionUuid(),
                // 미리 생성된 해설: 구조화 해설 마크다운 > 옛 보기별 해설 (#496, #521)
                structuredExplanation != null ? ChoiceExplanationComposer.toMarkdown(structuredExplanation) : selected.getExplanation(),
                structuredExplanation
        );
    }

    /** 실행 결과: 실행 환경이 실패해도 채점은 이미 저장됨 > 실행 결과 자리에 안내만 담음 */
    private Map<String, ExecuteResult> executeForResult(Question question, String selectedSql, String correctSql) {
        try {
            return cachedSandboxExecutor.executeAll(question, Arrays.asList(selectedSql, correctSql));
        } catch (RuntimeException e) {
            log.warn("[question submit] graded without execution result : question={}, cause={}",
                    question.getQuestionUuid(), e.getClass().getSimpleName());
            Map<String, ExecuteResult> unavailableBySql = new HashMap<>();
            if (selectedSql != null) unavailableBySql.put(selectedSql, EXECUTION_UNAVAILABLE);
            if (correctSql != null) unavailableBySql.put(correctSql, EXECUTION_UNAVAILABLE);
            return unavailableBySql;
        }
    }

    /** 같은 제출의 재전송인지: 같은 세트의 마지막 제출과 보기·세션이 같고 2분 안 (실패로 보인 화면에서 다시 누름) */
    private Optional<Submission> findRepeatedSubmission(UUID memberUuid, UUID questionUuid, UUID choiceSetId,
                                                        String selectedChoiceKey, UUID sessionUuid, LocalDateTime now) {
        return submissionRepository
                .findFirstByMemberUuidAndQuestionUuidAndChoiceSetUuidOrderBySubmittedAtDesc(memberUuid, questionUuid, choiceSetId)
                .filter(last -> last.getSelectedChoiceKey().equals(selectedChoiceKey)
                        && Objects.equals(last.getSessionUuid(), sessionUuid)
                        && last.getSubmittedAt().isAfter(now.minus(REPEAT_WINDOW)));
    }

    /** 정답 SQL: SQL 보기면 보기 본문, 결과 표(TEXT) 보기면 문제의 정답 SQL, 없으면 null */
    private static String correctSqlOrNull(Question question, QuestionChoiceSetItem correct) {
        String correctChoiceSql = sqlBodyOrNull(correct);
        if (correctChoiceSql != null || correct == null) {
            return correctChoiceSql;
        }
        String answerSql = question.getAnswerSql();
        return answerSql != null && !answerSql.isBlank() ? answerSql.strip() : null;
    }

    /** 실행할 SQL 본문: SQL 보기면 본문, 결과표(TEXT) 보기나 없는 보기면 null */
    private static String sqlBodyOrNull(QuestionChoiceSetItem item) {
        return item != null && item.getKind() == ChoiceKind.SQL ? item.getBody() : null;
    }

    /** 제출 채점 결과 + 저장된 제출 (트랜잭션 안에서 만든 값을 밖으로 넘김) */
    private record GradedSubmission(
            QuestionChoiceSetItem selected,
            QuestionChoiceSetItem correct,
            boolean isCorrect,
            Submission submission,
            QuestionChoiceSet choiceSet,
            boolean isRepeat) {}

    /** 세트 조회·문제 대조 > 선택지 조회 > 정답 판정 > 세트 소비 시각 > 제출 저장(재전송이면 기존 것) */
    private GradedSubmission gradeAndRecord(UUID memberUuid, UUID questionUuid, UUID choiceSetId,
                                            String selectedChoiceKey, UUID sessionUuid) {
        // 1. ChoiceSet 조회
        QuestionChoiceSet choiceSet = choiceSetRepository.findById(choiceSetId)
                .orElseThrow(() -> new CustomException(ErrorCode.CHOICE_SET_NOT_FOUND));

        // 세트 문제 <-> URL 문제 (다른 문제 세트로 채점하면 정오·기록이 엉뚱한 문제에 쌓임, #860)
        if (!questionUuid.equals(choiceSet.getQuestionUuid())) {
            log.warn("[question submit] rejected 400 : choice set belongs to another question, question={}, choiceSet={}",
                    questionUuid, choiceSetId);
            throw new CustomException(ErrorCode.QUIZ_SESSION_CHOICE_SET_MISMATCH);
        }

        // 내린 세트(DISABLED·REPORTED·FAILED)·비활성 문제는 채점하지 않음 (#879)
        if (!choiceSet.getStatus().isServable()) {
            log.warn("[question submit] rejected 404 : choice set not servable, choiceSet={}, status={}",
                    choiceSetId, choiceSet.getStatus());
            throw new CustomException(ErrorCode.CHOICE_SET_UNAVAILABLE);
        }
        if (!questionRepository.existsByQuestionUuidAndIsActiveTrue(questionUuid)) {
            log.warn("[question submit] rejected 404 : question inactive, question={}", questionUuid);
            throw new CustomException(ErrorCode.QUESTION_NOT_FOUND);
        }

        // 2. 선택한 선택지 조회
        QuestionChoiceSetItem selected = choiceSetItemRepository
                .findByChoiceSetUuidAndChoiceKey(choiceSetId, selectedChoiceKey)
                .orElseThrow(() -> new CustomException(ErrorCode.CHOICE_SET_ITEM_NOT_FOUND));

        // 3. 정답 선택지 조회
        List<QuestionChoiceSetItem> allItems = choiceSetItemRepository
                .findByChoiceSetUuidOrderBySortOrderAsc(choiceSetId);
        QuestionChoiceSetItem correct = allItems.stream()
                .filter(item -> Boolean.TRUE.equals(item.getIsCorrect()))
                .findFirst()
                .orElse(null);

        boolean isCorrect = Boolean.TRUE.equals(selected.getIsCorrect());

        // 4. ChoiceSet 소비 시각 기록 (최초 제출 시)
        if (choiceSet.getConsumedAt() == null) {
            choiceSet.setConsumedAt(LocalDateTime.now());
            choiceSetRepository.save(choiceSet);
        }

        // 5. 재전송이면 먼저 저장한 제출 그대로, 아니면 저장 (sessionUuid 포함 — AI 코멘트 세션 집계에 사용)
        LocalDateTime now = LocalDateTime.now();
        Optional<Submission> repeated = findRepeatedSubmission(
                memberUuid, questionUuid, choiceSetId, selectedChoiceKey, sessionUuid, now);
        if (repeated.isPresent()) {
            return new GradedSubmission(selected, correct, isCorrect, repeated.get(), choiceSet, true);
        }
        Submission submission = submissionRepository.save(Submission.builder()
                .memberUuid(memberUuid)
                .questionUuid(questionUuid)
                .choiceSetUuid(choiceSetId)
                .selectedChoiceKey(selectedChoiceKey)
                .isCorrect(isCorrect)
                .sessionUuid(sessionUuid)
                .submittedAt(now)
                .build());
        memberProgressCache.evictAfterCommit(memberUuid);
        return new GradedSubmission(selected, correct, isCorrect, submission, choiceSet, false);
    }

    public List<Submission> getSubmissionsByMember(UUID memberUuid) {
        return submissionRepository.findByMemberUuidOrderBySubmittedAtDesc(memberUuid);
    }

    /** 관리자 회원 상세: 제출 이력 한 페이지 (최신순) */
    public Page<Submission> getSubmissionPageByMember(UUID memberUuid, Pageable pageable) {
        return submissionRepository.findPageByMemberUuidOrderBySubmittedAtDesc(memberUuid, pageable);
    }

    /** 관리자 회원 상세: 총 제출 수 */
    public long countSubmissionsByMember(UUID memberUuid) {
        return submissionRepository.countByMemberUuid(memberUuid);
    }

    /** 관리자 회원 상세: 정답 제출 수 */
    public long countCorrectSubmissionsByMember(UUID memberUuid) {
        return submissionRepository.countByMemberUuidAndIsCorrectTrue(memberUuid);
    }

    public List<ExecutionLog> getRecentLogs() {
        return executionLogRepository.findTop20ByOrderByExecutedAtDesc();
    }

    /** 모니터링 필터: since 이후 SQL 실행 로그 최근 50건 (status 비어 있으면 전체, OK·ERROR·TIMEOUT 등 그대로 비교) */
    public List<ExecutionLog> getRecentLogs(LocalDateTime since, String status) {
        if (status == null || status.isBlank()) {
            return executionLogRepository.findTop50ByExecutedAtAfterOrderByExecutedAtDesc(since);
        }
        return executionLogRepository.findTop50ByExecutedAtAfterAndStatusOrderByExecutedAtDesc(since, status);
    }

    /** 최근 24시간 SQL 실행 집계 (DB 집계 쿼리 1회, 행을 메모리로 올리지 않음) */
    public MonitorStats getStats24h() {
        return getStatsSince(LocalDateTime.now().minusHours(24));
    }

    /** since 이후 SQL 실행 집계 */
    public MonitorStats getStatsSince(LocalDateTime since) {
        List<Object[]> rows = executionLogRepository.aggregateSince(since);
        Object[] row = rows.isEmpty() ? new Object[]{0L, 0L, null} : rows.get(0);
        long totalCount = row[0] == null ? 0 : ((Number) row[0]).longValue();
        long successCount = row[1] == null ? 0 : ((Number) row[1]).longValue();
        double averageElapsedMilliseconds = row[2] == null ? 0 : ((Number) row[2]).doubleValue();
        return new MonitorStats(successCount, totalCount - successCount, averageElapsedMilliseconds);
    }
}
