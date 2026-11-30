package com.passql.ai.client;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

/**
 * Claude 구조화 출력 (#1232): strict 스키마 변환, 쓸 수 없는 200 응답(거절·토큰 상한·빈 본문) > 다음 연결 대상 실패
 */
class ClaudeClientTest {

    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    @Test
    void strict_스키마는_모든_object_에_additionalProperties_false_지원_안_하는_제약_제거() throws Exception {
        String geminiSchema = """
                {"type": "OBJECT", "properties": {
                  "choices": {"type": "ARRAY", "minItems": 4, "maxItems": 4, "items": {"type": "OBJECT",
                    "properties": {"key": {"type": "STRING", "maxLength": 1}, "minimum": {"type": "INTEGER", "minimum": 0}},
                    "required": ["key", "minimum"], "propertyOrdering": ["key", "minimum"]}},
                  "memo": {"type": "STRING", "nullable": true}},
                 "required": ["choices"]}
                """;

        JsonNode strictSchema = AiResponseSchemaConverter.toStrictJsonSchema(geminiSchema);
        JsonNode choices = strictSchema.path("properties").path("choices");

        assertThat(strictSchema.path("additionalProperties").asBoolean(true)).isFalse();
        assertThat(choices.path("minItems").asInt()).isEqualTo(1);
        assertThat(choices.has("maxItems")).isFalse();
        assertThat(choices.path("items").path("additionalProperties").asBoolean(true)).isFalse();
        assertThat(choices.path("items").has("propertyOrdering")).isFalse();
        assertThat(choices.path("items").path("properties").path("key").has("maxLength")).isFalse();
        // 속성 이름 minimum 은 지우지 않고 그 안의 제약 키만 제거
        assertThat(choices.path("items").path("properties").path("minimum").toString()).isEqualTo("{\"type\":\"integer\"}");
        assertThat(strictSchema.path("properties").path("memo").path("type").toString()).isEqualTo("[\"string\",\"null\"]");
    }

    @Test
    void thinking_블록은_건너뛰고_text_블록_본문을_반환() throws Exception {
        JsonNode responseBody = OBJECT_MAPPER.readTree("""
                {"stop_reason": "end_turn", "content": [
                  {"type": "thinking", "thinking": "", "signature": "sig"},
                  {"type": "text", "text": "{\\"correctChoiceKey\\": \\"A\\"}"}]}
                """);

        assertThat(ClaudeClient.readUsableText(responseBody, "claude:chatStructured", "claude-haiku-5-5"))
                .isEqualTo("{\"correctChoiceKey\": \"A\"}");
    }

    @Test
    void 거절_토큰_상한_빈_본문은_상태_코드_없는_실패로_다음_연결_대상() throws Exception {
        JsonNode refusal = OBJECT_MAPPER.readTree("""
                {"stop_reason": "refusal", "stop_details": {"type": "refusal", "category": "reasoning_extraction"},
                 "content": [], "usage": {"input_tokens": 3900, "output_tokens": 0}}
                """);
        JsonNode maxTokens = OBJECT_MAPPER.readTree("""
                {"stop_reason": "max_tokens", "content": [{"type": "text", "text": "{\\"correct"}]}
                """);
        JsonNode emptyBody = OBJECT_MAPPER.readTree("""
                {"stop_reason": "end_turn", "content": [{"type": "tool_use", "name": "submit_response", "input": {}}]}
                """);

        assertUnusable(refusal, "CLAUDE_REFUSAL_REASONING_EXTRACTION");
        assertUnusable(maxTokens, "CLAUDE_MAX_TOKENS");
        assertUnusable(emptyBody, "CLAUDE_EMPTY");
    }

    private static void assertUnusable(JsonNode responseBody, String expectedErrorType) {
        assertThatThrownBy(() -> ClaudeClient.readUsableText(responseBody, "claude:chatStructured", "claude-haiku-5-5"))
                .isInstanceOfSatisfying(AiProviderException.class, exception -> {
                    assertThat(exception.toErrorType()).isEqualTo(expectedErrorType);
                    assertThat(AiFallbackPolicy.shouldTryNextConnection(exception)).isTrue();
                });
    }
}
