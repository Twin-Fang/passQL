package com.passql.question.service;

import com.passql.ai.client.AiGatewayClient;
import com.passql.ai.dto.*;
import com.passql.common.audit.AdminAuditEvent;
import com.passql.common.audit.constant.AdminAuditAction;
import com.passql.common.audit.constant.AdminAuditTargetType;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.meta.constant.PromptKey;
import com.passql.meta.entity.PromptTemplate;
import com.passql.meta.service.PromptService;
import com.passql.question.constant.ChoiceKind;
import com.passql.question.constant.ChoiceSetPolicy;
import com.passql.question.constant.ChoiceSetSource;
import com.passql.question.constant.ChoiceSetStatus;
import com.passql.question.constant.Dialect;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.dto.CuratedChoiceDto;
import com.passql.question.dto.PostgresCompatibleSql;
import com.passql.question.dto.QuestionFormatChoice;
import com.passql.question.dto.QuestionFormatInput;
import com.passql.question.entity.Question;
import com.passql.question.entity.QuestionChoiceSet;
import com.passql.question.entity.QuestionChoiceSetItem;
import com.passql.question.event.QuestionSavedEvent;
import com.passql.question.repository.QuestionChoiceSetItemRepository;
import com.passql.question.repository.QuestionChoiceSetRepository;
import com.passql.question.repository.QuestionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * 관리자 문제 등록용 AI 생성 서비스.
 * <p>
 * - AI 문제 생성 (generate) → AiGatewayClient
 * - 검수 후 저장 (createQuestionWithSeedSet) → Question + ChoiceSet + Items 트랜잭션
 * - 저장 뒤 벡터 색인 적재: QuestionSavedEvent > QuestionVectorIndexService (커밋 후)
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class QuestionGenerateService {

    private final AiGatewayClient aiGatewayClient;
    private final PromptService promptService;
    private final QuestionRepository questionRepository;
    private final QuestionChoiceSetRepository choiceSetRepository;
    private final QuestionChoiceSetItemRepository choiceSetItemRepository;
    private final ApplicationEventPublisher eventPublisher;
    private final OracleSqlCompatibilityConverter oracleSqlCompatibilityConverter;

    /**
     * AI에게 문제를 생성 요청한다 (저장하지 않음, 관리자 preview 용).
     */
    public GenerateQuestionFullResult generate(QuestionFullContextDto context) {
        PromptTemplate prompt = promptService.getActivePrompt(PromptKey.GENERATE_QUESTION_FULL);

        Map<String, Object> responseSchema = Map.of(
                "type", "object",
                "properties", Map.of(
                        "stem", Map.of("type", "string"),
                        "answer_sql", Map.of("type", "string"),
                        "seed_choices", Map.of(
                                "type", "array",
                                "minItems", 4, "maxItems", 4,
                                "items", Map.of(
                                        "type", "object",
                                        "properties", Map.of(
                                                "key", Map.of("type", "string"),
                                                "body", Map.of("type", "string"),
                                                "is_correct", Map.of("type", "boolean"),
                                                "rationale", Map.of("type", "string")
                                        ),
                                        "required", List.of("key", "body", "is_correct", "rationale")
                                )
                        )
                ),
                "required", List.of("stem", "answer_sql", "seed_choices")
        );

        LlmConfigDto llmConfig = PromptLlmConfigFactory.toLlmConfig(prompt, prompt.getUserTemplate(), responseSchema);

        GenerateQuestionFullRequest request = new GenerateQuestionFullRequest(context, llmConfig);
        return aiGatewayClient.generateQuestionFull(request);
    }

    /**
     * 관리자 직접 등록: Oracle 문법 치환(NVL, SYSDATE) > 남은 Oracle 전용 문법 시 CONCEPT_ONLY 전환 > 문제만 저장
     * 편집(updateQuestion)·검수 후 저장(createQuestionWithSeedSet)은 치환하지 않음
     */
    @Transactional
    public Question createQuestionWithOracleConversion(
            UUID topicUuid,
            UUID subtopicUuid,
            int difficulty,
            ExecutionMode executionMode,
            String stem,
            String schemaDdl,
            String schemaSampleData,
            String schemaIntent,
            String answerSql,
            String hint,
            ChoiceSetPolicy choiceSetPolicy
    ) {
        PostgresCompatibleSql compatibleSql = oracleSqlCompatibilityConverter.toPostgresCompatible(
                schemaDdl, schemaSampleData, answerSql, stem);
        ExecutionMode savedMode = compatibleSql.resolveExecutionMode(executionMode);
        if (savedMode != executionMode) {
            log.info("[register] Oracle 전용 문법 감지 → CONCEPT_ONLY 자동 전환: keyword={}", compatibleSql.oracleOnlyKeyword());
        }
        return createQuestionOnly(topicUuid, subtopicUuid, difficulty, savedMode,
                stem, compatibleSql.schemaDdl(), compatibleSql.schemaSampleData(), schemaIntent,
                compatibleSql.answerSql(), hint, choiceSetPolicy);
    }

    /**
     * 관리자 직접 입력으로 Question만 저장 (선택지 없음, AI가 나중에 자동 생성).
     */
    @Transactional
    public Question createQuestionOnly(
            UUID topicUuid,
            UUID subtopicUuid,
            int difficulty,
            ExecutionMode executionMode,
            String stem,
            String schemaDdl,
            String schemaSampleData,
            String schemaIntent,
            String answerSql,
            String hint,
            ChoiceSetPolicy choiceSetPolicy
    ) {
        ExecutionMode mode = executionMode != null ? executionMode : ExecutionMode.EXECUTABLE;
        if (mode == ExecutionMode.EXECUTABLE) {
            if (schemaDdl == null || schemaDdl.isBlank()) {
                throw new CustomException(ErrorCode.QUESTION_GENERATE_INPUT_INVALID);
            }
            if (answerSql == null || answerSql.isBlank()) {
                throw new CustomException(ErrorCode.QUESTION_GENERATE_INPUT_INVALID);
            }
        }

        // 개념 문제 보기 정책 (CURATED_ONLY 만, #1236, Oracle 전용 문법 개념형 전환 포함)
        String conceptPolicyRejectReason = CuratedChoiceValidator.findConceptPolicyRejectReason(mode, choiceSetPolicy);
        if (conceptPolicyRejectReason != null) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, conceptPolicyRejectReason);
        }

        // 문항 형식 규칙 (#905, 직접 등록·가져오기 새 문항 공통)
        QuestionFormatGate.requirePassed(QuestionFormatInput.withoutChoices(stem, hint, schemaDdl, schemaSampleData, mode,
                answerSql, choiceSetPolicy));

        Question question = Question.builder()
                .topicUuid(topicUuid)
                .subtopicUuid(subtopicUuid)
                .difficulty(difficulty)
                .executionMode(mode)
                .dialect(Dialect.POSTGRESQL)
                .stem(stem)
                .schemaDdl(schemaDdl)
                .schemaSampleData(schemaSampleData)
                .schemaIntent(schemaIntent)
                .answerSql(answerSql)
                .hint(hint)
                .choiceSetPolicy(choiceSetPolicy != null ? choiceSetPolicy : ChoiceSetPolicy.AI_ONLY)
                .isActive(true)
                .build();
        question = questionRepository.saveAndFlush(question);
        log.info("[question-register] saved: questionUuid={}", question.getQuestionUuid());
        eventPublisher.publishEvent(AdminAuditEvent.of(AdminAuditTargetType.QUESTION, question.getQuestionUuid(),
                AdminAuditAction.CREATE, null, QuestionAuditSummary.of(question)));

        // Qdrant 임베딩 적재 (커밋 후 비동기, 실패해도 문제 등록 흐름에 영향 없음)
        eventPublisher.publishEvent(new QuestionSavedEvent(question.getQuestionUuid()));

        return question;
    }

    /**
     * 관리자 검수 후 저장: Question + seed ChoiceSet + Items.
     */
    @Transactional
    public Question createQuestionWithSeedSet(
            UUID topicUuid,
            UUID subtopicUuid,
            int difficulty,
            String schemaDdl,
            String schemaSampleData,
            String schemaIntent,
            String stem,
            String answerSql,
            String hint,
            ChoiceSetPolicy choiceSetPolicy,
            List<GeneratedChoiceDto> seedChoices
    ) {
        // 보기 세트 규칙 (정책 CURATED_ONLY, 보기 4개, 정답 1개, 키·본문·근거, 본문 중복, #1236)
        List<CuratedChoiceDto> curatedChoices = seedChoices.stream()
                .map(choice -> new CuratedChoiceDto(choice.key(), ChoiceKind.SQL.name(), choice.body(), choice.isCorrect(),
                        choice.rationale()))
                .toList();
        String choiceRejectReason = CuratedChoiceValidator.findRejectReason(choiceSetPolicy, ExecutionMode.CONCEPT_ONLY,
                curatedChoices);
        if (choiceRejectReason != null) {
            throw new CustomException(ErrorCode.QUESTION_GENERATE_INPUT_INVALID, choiceRejectReason);
        }

        // 문항 형식 규칙 (#905, AI 생성 초안을 관리자가 검수한 보기 포함)
        List<QuestionFormatChoice> formatChoices = seedChoices.stream()
                .map(choice -> new QuestionFormatChoice(choice.key(), true, choice.body(), choice.rationale()))
                .toList();
        QuestionFormatGate.requirePassed(new QuestionFormatInput(stem, hint, schemaDdl, schemaSampleData, false, formatChoices));

        Question question = Question.builder()
                .topicUuid(topicUuid)
                .subtopicUuid(subtopicUuid)
                .difficulty(difficulty)
                .executionMode(ExecutionMode.CONCEPT_ONLY)
                .dialect(Dialect.POSTGRESQL)
                .stem(stem)
                .schemaDdl(schemaDdl)
                .schemaSampleData(schemaSampleData)
                .schemaIntent(schemaIntent)
                .answerSql(answerSql)
                .hint(hint)
                .choiceSetPolicy(choiceSetPolicy != null ? choiceSetPolicy : ChoiceSetPolicy.AI_ONLY)
                .isActive(true)
                .build();
        question = questionRepository.saveAndFlush(question);

        // Seed ChoiceSet 저장
        QuestionChoiceSet seedSet = QuestionChoiceSet.builder()
                .questionUuid(question.getQuestionUuid())
                .source(ChoiceSetSource.ADMIN_SEED)
                .status(ChoiceSetStatus.OK)
                .generationAttempts(1)
                .sandboxValidationPassed(false) // 관리자 검수이므로 별도 sandbox 필요 없음
                .isReusable(true)
                .build();
        seedSet = choiceSetRepository.saveAndFlush(seedSet);

        for (int i = 0; i < seedChoices.size(); i++) {
            GeneratedChoiceDto c = seedChoices.get(i);
            QuestionChoiceSetItem item = QuestionChoiceSetItem.builder()
                    .choiceSetUuid(seedSet.getChoiceSetUuid())
                    .choiceKey(c.key())
                    .sortOrder(i)
                    .kind(ChoiceKind.SQL)
                    .body(c.body())
                    .isCorrect(c.isCorrect())
                    .rationale(c.rationale())
                    .build();
            choiceSetItemRepository.save(item);
        }

        log.info("[question-gen] saved: questionUuid={}, seedSetUuid={}",
                question.getQuestionUuid(), seedSet.getChoiceSetUuid());
        eventPublisher.publishEvent(AdminAuditEvent.of(AdminAuditTargetType.QUESTION, question.getQuestionUuid(),
                AdminAuditAction.CREATE, null, QuestionAuditSummary.of(question)));

        // Qdrant 임베딩 적재 (커밋 후 비동기, 실패해도 문제 등록 흐름에 영향 없음)
        eventPublisher.publishEvent(new QuestionSavedEvent(question.getQuestionUuid()));

        return question;
    }
}
