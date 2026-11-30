package com.passql.ai.client;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.passql.ai.constant.AiCallSource;
import com.passql.ai.constant.AiProvider;
import com.passql.ai.dto.AiConnectionTarget;
import com.passql.ai.service.AiCallLogService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.Locale;
import java.util.Map;

/**
 * Claude Messages API: 일반·JSON 강제 응답(구조화 출력), 호출 기록(연결·모델·지연·토큰) (#688, #695, #1232)
 * 거절·토큰 상한·빈 응답은 200 이어도 실패로 기록 > AiChatClient 가 다음 연결로 넘김
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class ClaudeClient implements AiProviderClient {

    private static final String MESSAGES_URL = "https://api.anthropic.com/v1/messages";
    private static final String MODELS_URL = "https://api.anthropic.com/v1/models/";
    private static final String API_VERSION = "2023-06-01";
    // 호출 기록 endpointPath (직접 호출 기능 구분)
    static final String CHAT_ENDPOINT_PATH = "claude:chat";
    static final String CHAT_STRUCTURED_ENDPOINT_PATH = "claude:chatStructured";
    // 구조화 응답은 모델 기본 thinking 사용 > 본문 몫 maxTokens 위에 thinking 몫을 더함 (쓴 만큼만 과금)
    static final int STRUCTURED_THINKING_HEADROOM_TOKENS = 8192;
    // 본문을 쓸 수 없는 stop_reason (거절·토큰 상한)
    private static final String STOP_REASON_REFUSAL = "refusal";
    private static final String STOP_REASON_MAX_TOKENS = "max_tokens";

    private final AiProviderHttpClient aiProviderHttpClient;
    private final AiCallLogService aiCallLogService;

    @Override
    public AiProvider provider() {
        return AiProvider.CLAUDE;
    }

    /** 일반 텍스트 응답 (text 블록 이어 붙임, temperature 는 Claude 최신 모델이 거부해 미전송) */
    @Override
    public String chat(AiConnectionTarget connection, String model, String systemPrompt, String userPrompt,
                       float temperature, int maxTokens) {
        ObjectNode requestBody = buildRequestBody(model, systemPrompt, userPrompt, maxTokens);
        // thinking 끔: 켜져 있으면 thinking 토큰이 max_tokens 를 먼저 써서 본문이 비거나 잘림
        requestBody.putObject("thinking").put("type", "disabled");
        return sendMessages(connection, CHAT_ENDPOINT_PATH, model, requestBody);
    }

    /**
     * JSON 강제 응답: 응답 스키마 > strict JSON Schema > output_config.format > text 블록 JSON
     * 도구 강제 호출(tool_choice) 대신 구조화 출력: Opus·Sonnet 5.5 가 강제 호출·thinking 끔을 400 으로 거부,
     * 강제 호출은 thinking 을 건너뛰어 풀이 없이 답함 (#1232)
     */
    @Override
    public String chatStructured(AiConnectionTarget connection, String model, String systemPrompt, String userPrompt,
                                 float temperature, int maxTokens, String responseSchemaJson) {
        ObjectNode requestBody = buildRequestBody(model, systemPrompt, userPrompt, maxTokens + STRUCTURED_THINKING_HEADROOM_TOKENS);
        requestBody.putObject("output_config").putObject("format")
                .put("type", "json_schema")
                .set("schema", AiResponseSchemaConverter.toStrictJsonSchema(responseSchemaJson));
        return sendMessages(connection, CHAT_STRUCTURED_ENDPOINT_PATH, model, requestBody);
    }

    /** 모델 조회 (GET /v1/models/{model}, 과금 없음) */
    @Override
    public void verifyConnection(String apiKey, String model) {
        aiProviderHttpClient.get(provider(), MODELS_URL + model, toHeaders(apiKey));
    }

    private ObjectNode buildRequestBody(String model, String systemPrompt, String userPrompt, int maxTokens) {
        ObjectNode requestBody = aiProviderHttpClient.objectMapper().createObjectNode();
        requestBody.put("model", model);
        requestBody.put("max_tokens", maxTokens);
        requestBody.put("system", systemPrompt == null ? "" : systemPrompt);
        requestBody.putArray("messages").addObject().put("role", "user").put("content", userPrompt);
        return requestBody;
    }

    /** Messages API 1건 > 본문 text + 호출 기록 (성공·실패 공통, 쓸 수 없는 200 응답도 실패로 기록) */
    private String sendMessages(AiConnectionTarget connection, String endpointPath, String model, ObjectNode requestBody) {
        long startedAtMilliseconds = System.currentTimeMillis();
        JsonNode usage = null;
        try {
            JsonNode responseBody = aiProviderHttpClient.post(provider(), MESSAGES_URL, toHeaders(connection.apiKey()), requestBody);
            usage = responseBody.path("usage");
            String text = readUsableText(responseBody, endpointPath, model);
            aiCallLogService.recordConnectionCall(AiCallSource.CLAUDE_DIRECT, connection.connectionName(), endpointPath, model,
                    true, System.currentTimeMillis() - startedAtMilliseconds, null,
                    readTokenCount(usage, "input_tokens"), readTokenCount(usage, "output_tokens"));
            return text;
        } catch (AiProviderException e) {
            aiCallLogService.recordConnectionCall(AiCallSource.CLAUDE_DIRECT, connection.connectionName(), endpointPath, model,
                    false, System.currentTimeMillis() - startedAtMilliseconds, e.toErrorType(),
                    readTokenCount(usage, "input_tokens"), readTokenCount(usage, "output_tokens"));
            throw e;
        }
    }

    /**
     * 응답 > 본문 text (thinking 블록 제외, text 블록 이어 붙임)
     * 쓸 수 없는 응답 3가지 > AiProviderException: 거절(refusal), 토큰 상한(max_tokens, JSON 잘림), 빈 본문
     */
    static String readUsableText(JsonNode responseBody, String endpointPath, String model) {
        String stopReason = responseBody.path("stop_reason").asText("");
        if (STOP_REASON_REFUSAL.equals(stopReason)) {
            String category = responseBody.path("stop_details").path("category").asText("none");
            log.warn("[claude call] rejected refusal : endpoint={}, model={}, category={}", endpointPath, model, category);
            throw AiProviderException.unusableResponse(AiProvider.CLAUDE, "REFUSAL_" + category.toUpperCase(Locale.ROOT));
        }
        if (STOP_REASON_MAX_TOKENS.equals(stopReason)) {
            log.warn("[claude call] rejected max_tokens : endpoint={}, model={}", endpointPath, model);
            throw AiProviderException.unusableResponse(AiProvider.CLAUDE, "MAX_TOKENS");
        }
        StringBuilder text = new StringBuilder();
        for (JsonNode block : responseBody.path("content")) {
            if ("text".equals(block.path("type").asText())) {
                text.append(block.path("text").asText());
            }
        }
        if (text.toString().isBlank()) {
            log.warn("[claude call] rejected empty : endpoint={}, model={}, stopReason={}", endpointPath, model, stopReason);
            throw AiProviderException.unusableResponse(AiProvider.CLAUDE, "EMPTY");
        }
        return text.toString();
    }

    private static Integer readTokenCount(JsonNode usage, String fieldName) {
        return usage != null && usage.has(fieldName) ? usage.path(fieldName).asInt() : null;
    }

    private static Map<String, String> toHeaders(String apiKey) {
        return Map.of("x-api-key", apiKey, "anthropic-version", API_VERSION);
    }
}
