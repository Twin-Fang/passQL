package com.passql.question.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.passql.ai.client.AiChatClient;
import com.passql.ai.dto.GeneratedChoiceDto;
import com.passql.meta.entity.PromptTemplate;
import com.passql.question.entity.Question;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * 개념 보기 정답 교차 검증 (#1251): 문제 본문·보기 본문만으로 별도 AI 풀이 > 정답 키 1개
 * 생성 쪽 정답 표시·근거는 넣지 않음, 호출 실패·판정 불가는 풀이 실패로 반환 (예외 없음)
 */
@Slf4j
@Component
@RequiredArgsConstructor
class ConceptAnswerVerifier {

    private static final String RESOURCE_DIRECTORY = "/ai-prompts/concept-answer-verification/";
    private static final String SYSTEM_INSTRUCTION = readResource("system-instruction.md");
    private static final String RESPONSE_SCHEMA_JSON = readResource("response-schema.json");
    // 응답 토큰 상한 (키 1개 + 근거 한 문장)
    private static final int MAX_OUTPUT_TOKENS = 1024;
    // 풀이는 결정적으로 (생성 프롬프트 온도와 무관)
    private static final float SOLVE_TEMPERATURE = 0.0f;
    private static final ObjectMapper RESPONSE_MAPPER = new ObjectMapper();

    private final AiChatClient aiChatClient;

    /** 풀이 결과: 정답 키(풀이 실패면 null) + 실패 사유 */
    record SolvedAnswer(String choiceKey, String failureReason) {
        boolean isSolved() {
            return choiceKey != null;
        }
    }

    /** 문제·보기 > AI 풀이 정답 키 (모델 = 개념 생성 프롬프트 설정) */
    SolvedAnswer solve(Question question, List<GeneratedChoiceDto> choices, PromptTemplate modelSetting) {
        String rawResponse;
        try {
            rawResponse = aiChatClient.chatStructured(modelSetting.getModel(), SYSTEM_INSTRUCTION,
                    buildUserPrompt(question, choices), SOLVE_TEMPERATURE, MAX_OUTPUT_TOKENS, RESPONSE_SCHEMA_JSON);
        } catch (Exception e) {
            log.warn("[concept choice verify] ai call failed : question={}, error={}",
                    question.getQuestionUuid(), e.getClass().getSimpleName());
            return new SolvedAnswer(null, "ai call failed");
        }
        return toSolvedAnswer(rawResponse, choices);
    }

    /** 문제 입력: 본문 > 보기 키·본문 (정답 표시·근거·힌트 제외) */
    static String buildUserPrompt(Question question, List<GeneratedChoiceDto> choices) {
        StringBuilder prompt = new StringBuilder("[문제]\n")
                .append(question.getStem() == null ? "" : question.getStem().trim()).append("\n\n[보기]\n");
        choices.forEach(choice -> prompt.append(choice.key()).append(". ").append(choice.body().trim()).append("\n"));
        return prompt.toString();
    }

    /** 응답 원문 > 풀이 결과 (JSON 아님·빈 키·보기에 없는 키 > 판정 불가) */
    static SolvedAnswer toSolvedAnswer(String rawResponse, List<GeneratedChoiceDto> choices) {
        if (rawResponse == null || rawResponse.isBlank()) {
            return new SolvedAnswer(null, "empty response");
        }
        // 코드 블록으로 감싼 응답 허용
        String json = rawResponse.strip().replaceFirst("^```(?:json)?\\s*", "").replaceFirst("\\s*```$", "");
        String answerChoiceKey;
        try {
            JsonNode response = RESPONSE_MAPPER.readTree(json);
            answerChoiceKey = response.path("answerChoiceKey").asText("").strip();
        } catch (IOException e) {
            return new SolvedAnswer(null, "unparsable response");
        }
        boolean isKnownKey = choices.stream().anyMatch(choice -> choice.key().equalsIgnoreCase(answerChoiceKey));
        if (answerChoiceKey.isEmpty() || !isKnownKey) {
            return new SolvedAnswer(null, "undecided key: '" + answerChoiceKey + "'");
        }
        return new SolvedAnswer(answerChoiceKey, null);
    }

    private static String readResource(String fileName) {
        try (InputStream inputStream = ConceptAnswerVerifier.class.getResourceAsStream(RESOURCE_DIRECTORY + fileName)) {
            if (inputStream == null) {
                throw new IllegalStateException("prompt resource missing: " + RESOURCE_DIRECTORY + fileName);
            }
            return new String(inputStream.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
