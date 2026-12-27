package com.passql.application.service;

import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.dto.ExecuteResult;
import com.passql.question.dto.SubmitResult;
import com.passql.question.entity.Question;
import com.passql.question.entity.QuestionChoice;
import com.passql.question.repository.QuestionChoiceRepository;
import com.passql.question.service.QuestionService;
import com.passql.question.service.CachedSandboxExecutor;
import com.passql.question.service.SandboxExecutor;
import com.passql.question.service.SqlSafetyValidator;
import com.passql.submission.service.SubmissionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

/**
 * 크로스 도메인 서비스 - 문제 실행 흐름 (Question + Sandbox + AI + Submission)
 */
@Service
@RequiredArgsConstructor
public class QuestionExecutionService {
    private final QuestionService questionService;
    private final SqlSafetyValidator sqlSafetyValidator;
    private final SandboxExecutor sandboxExecutor;
    private final CachedSandboxExecutor cachedSandboxExecutor;
    private final SubmissionService submissionService;
    private final QuestionChoiceRepository questionChoiceRepository;
    private final MemberSqlExecutionSlots memberSqlExecutionSlots;

    /**
     * 선택지·실습 SQL 실행: 실행형 문제 확인 > 안전 검사 > 회원당 동시 실행 확인 > 결과 캐시 우선 실행 (#727)
     * 영구 sandbox DB 가 있으면 그 DB, 없으면 임시 DB(DDL+샘플 적용 후 drop)에서 실행
     */
    public ExecuteResult executeChoice(UUID memberUuid, UUID questionUuid, String sql) {
        return executeChoice(memberUuid, questionService.getQuestionEntity(questionUuid), sql);
    }

    /** 이미 조회한 문제로 실행 (오류 해설이 서버 실행 오류를 얻을 때 재조회 없이) */
    public ExecuteResult executeChoice(UUID memberUuid, Question question, String sql) {
        if (question.getExecutionMode() != ExecutionMode.EXECUTABLE) {
            throw new CustomException(ErrorCode.INVALID_EXECUTION_MODE);
        }
        sqlSafetyValidator.validate(sql);
        return memberSqlExecutionSlots.run(memberUuid, () -> cachedSandboxExecutor.execute(question, sql));
    }

    /**
     * 제출 + 실행 결과 비교.
     * EXECUTABLE: selectedKey의 SQL과 answerSql을 각각 실행하여 결과를 SubmitResult에 포함.
     * CONCEPT_ONLY: SQL 실행 없이 정답 키 비교만 수행.
     */
    public SubmitResult submitWithResult(UUID questionUuid, UUID memberUuid, String selectedChoiceKey) {
        // null/blank 선택지 키 방어
        if (selectedChoiceKey == null || selectedChoiceKey.isBlank()) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE);
        }

        Question question = questionService.getQuestionEntity(questionUuid);

        List<QuestionChoice> choices = questionChoiceRepository.findByQuestionUuidOrderBySortOrderAsc(questionUuid);
        QuestionChoice selected = choices.stream()
                .filter(c -> selectedChoiceKey.equals(c.getChoiceKey()))
                .findFirst()
                // 선택지가 존재하지 않으면 잘못된 입력 — QUESTION_NOT_FOUND가 아님
                .orElseThrow(() -> new CustomException(ErrorCode.CHOICE_SET_NOT_FOUND));
        QuestionChoice correct = choices.stream()
                .filter(c -> Boolean.TRUE.equals(c.getIsCorrect()))
                .findFirst()
                .orElse(null);

        boolean isCorrect = Boolean.TRUE.equals(selected.getIsCorrect());
        String correctKey = correct != null ? correct.getChoiceKey() : null;
        String rationale = selected.getRationale();

        // 제출 기록 저장 — SubmissionService.submit() 경유 (choiceSetId 없는 레거시 경로이므로 결과는 버림)
        // QuestionExecutionService는 구 QuestionChoice 기반 경로 — 현재 컨트롤러는 SubmissionService를 직접 호출하므로 이 경로는 미사용

        if (question.getExecutionMode() == ExecutionMode.EXECUTABLE) {
            String dbName = question.getSandboxDbName();
            String selectedSql = selected.getBody();
            String correctSql = question.getAnswerSql();

            ExecuteResult selectedResult = null;
            ExecuteResult correctResult = null;

            // sandboxDbName이 없는 레거시 문제는 questionUuid 문자열을 DB명으로 폴백
            if (dbName == null || dbName.isBlank()) {
                dbName = questionUuid.toString();
            }
            if (dbName != null && !dbName.isBlank()) {
                // 제출 경로도 executeChoice와 동일하게 안전성 검증 적용
                if (selectedSql != null && !selectedSql.isBlank()) {
                    sqlSafetyValidator.validate(selectedSql);
                    selectedResult = sandboxExecutor.execute(dbName, selectedSql);
                }
                if (correctSql != null && !correctSql.isBlank()) {
                    sqlSafetyValidator.validate(correctSql);
                    correctResult = sandboxExecutor.execute(dbName, correctSql);
                }
            }

            // SubmitResult 필드 순서: isCorrect, correctKey, rationale, selectedResult, correctResult, correctSql, selectedSql, submissionUuid, explanation, structuredExplanation
            // 레거시 경로(구 QuestionChoice 기반) — submissionUuid 없음
            return new SubmitResult(isCorrect, correctKey, rationale, selectedResult, correctResult, correctSql, selectedSql, null, null, null);
        }

        // CONCEPT_ONLY: SQL 실행 없이 반환
        return new SubmitResult(isCorrect, correctKey, rationale, null, null, null, null, null, null, null);
    }
}
