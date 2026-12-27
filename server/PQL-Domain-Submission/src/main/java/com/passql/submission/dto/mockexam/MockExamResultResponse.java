package com.passql.submission.dto.mockexam;

import com.passql.question.dto.QuestionSchemaTable;
import com.passql.submission.constant.MockExamFailReason;
import com.passql.submission.constant.MockExamRoundType;
import com.passql.submission.constant.MockExamSubject;
import com.passql.submission.constant.MockExamSubmitReason;
import io.swagger.v3.oas.annotations.media.Schema;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * 응시 결과: 총점·합격·불합격 이유·회차 순위·문항별 정오 (모두 공개)
 * 과목별 점수·토픽별 정답률·문항 해설은 프로 전용 (무료는 비우고 lockedSections 표시)
 * 다음에 할 일은 등급별: 프로는 과목·토픽 기준 처방, 무료는 공개 정보만 쓴 처방
 */
public record MockExamResultResponse(
    UUID attemptUuid,
    UUID roundUuid,
    int roundNumber,
    String title,
    @Schema(description = "회차 종류 (MOCK 모의고사, PAST_EXAM 기출 복원, #1079)") MockExamRoundType roundType,
    MockExamSubmitReason submitReason,
    LocalDateTime startedAt,
    LocalDateTime submittedAt,
    @Schema(description = "푼 시간 (초, 시작 ~ 제출, 시험 시간 상한)") long elapsedSeconds,
    int totalScore,
    int maxScore,
    int passScore,
    int correctCount,
    int questionCount,
    boolean isPassed,
    MockExamFailReason failReason,
    @Schema(description = "합격선 여유 문장 (예: 합격선까지 3문제 더 맞히면 돼요 / 합격선보다 2문제 여유가 있어요, #1111)")
    String passMarginText,
    @Schema(nullable = true, description = "같은 회차 응시자 중 내 위치 (응시자 10명 미만이면 null)") MockExamRanking ranking,
    List<SubjectResult> subjects,
    List<TopicResult> topics,
    List<QuestionMark> questionMarks,
    List<QuestionReview> reviews,
    @Schema(nullable = true) MockExamNextStep nextStep,
    @Schema(description = "무료 회원 응답에서 뺀 묶음 이름 (MOCK_EXAM_SUBJECT_DETAIL, MOCK_EXAM_REVIEW)")
    List<String> lockedSections,
    @Schema(description = "마감 뒤에 도착해 반영하지 않은 답의 수 (제출 응답에만, 그 외 0)") int unappliedAnswerCount
) {

    public record SubjectResult(MockExamSubject subject, String name, int correctCount, int questionCount,
                                int score, int maxScore, int failBelowScore, boolean isFailed,
                                @Schema(description = "과락 여유 (예: 과락까지 여유 2문제 / 과락을 넘으려면 1문제 더, #1111)")
                                String failMarginText) {
    }

    public record TopicResult(UUID topicUuid, String topicName, MockExamSubject subject, int correctCount, int questionCount) {
    }

    public record QuestionMark(int questionNumber, MockExamSubject subject, boolean isAnswered,
                               boolean isCorrect, boolean isFlagged) {
    }

    public record QuestionReview(
        int questionNumber,
        MockExamSubject subject,
        UUID questionUuid,
        @Schema(nullable = true) String topicName,
        @Schema(nullable = true, description = "토픽 UUID (개념 학습·토픽 풀기 링크용, 없으면 null)") UUID topicUuid,
        String stem,
        @Schema(nullable = true, description = "지문 아래 그림 SVG (없으면 null, #1132)") String figureSvg,
        @Schema(nullable = true) String schemaDisplay,
        List<QuestionSchemaTable> schemaTables,
        List<MockExamChoice> choices,
        @Schema(nullable = true) String selectedChoiceKey,
        String correctChoiceKey,
        boolean isCorrect,
        @Schema(nullable = true) String explanationSummary
    ) {
    }

    /** 프로 전용 묶음 제거본 (무료 회원 응답): 다음에 할 일은 무료용으로 교체 */
    public MockExamResultResponse withoutProSections(List<String> addedLockedSections, MockExamNextStep freeNextStep) {
        List<String> mergedLockedSections = new ArrayList<>(lockedSections);
        mergedLockedSections.addAll(addedLockedSections);
        return new MockExamResultResponse(attemptUuid, roundUuid, roundNumber, title, roundType, submitReason, startedAt,
            submittedAt, elapsedSeconds, totalScore, maxScore, passScore, correctCount, questionCount, isPassed,
            failReason, passMarginText, ranking, List.of(), List.of(), questionMarks, List.of(), freeNextStep, mergedLockedSections,
            unappliedAnswerCount);
    }

    /** 다음에 할 일 붙이기 */
    public MockExamResultResponse withNextStep(MockExamNextStep plannedNextStep) {
        return new MockExamResultResponse(attemptUuid, roundUuid, roundNumber, title, roundType, submitReason, startedAt,
            submittedAt, elapsedSeconds, totalScore, maxScore, passScore, correctCount, questionCount, isPassed,
            failReason, passMarginText, ranking, subjects, topics, questionMarks, reviews, plannedNextStep, lockedSections,
            unappliedAnswerCount);
    }

    /** 반영하지 않은 답의 수 붙이기 */
    public MockExamResultResponse withUnappliedAnswerCount(int count) {
        return new MockExamResultResponse(attemptUuid, roundUuid, roundNumber, title, roundType, submitReason, startedAt,
            submittedAt, elapsedSeconds, totalScore, maxScore, passScore, correctCount, questionCount, isPassed,
            failReason, passMarginText, ranking, subjects, topics, questionMarks, reviews, nextStep, lockedSections, count);
    }
}
