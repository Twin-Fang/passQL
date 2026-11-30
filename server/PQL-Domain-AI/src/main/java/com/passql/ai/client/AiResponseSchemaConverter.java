package com.passql.ai.client;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;

import java.util.Map;
import java.util.Set;

/**
 * Gemini 응답 스키마(type 대문자, nullable) > JSON Schema (type 소문자, null 허용 type 배열)
 * Claude 구조화 출력·OpenAI 시스템 지시 공통 (AI 서버 llm_schema.py 와 같은 규칙)
 */
public final class AiResponseSchemaConverter {

    // Gemini 스키마 전용 키 (JSON Schema 에 없음 > 제거)
    private static final String GEMINI_PROPERTY_ORDERING_KEY = "propertyOrdering";
    private static final String GEMINI_NULLABLE_KEY = "nullable";
    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();
    // Claude 구조화 출력이 거부(400)하는 제약 키 > strict 변환 때 제거 (개수·길이·범위는 검증기가 따로 봄)
    private static final Set<String> STRICT_UNSUPPORTED_KEYS = Set.of("maxItems", "minLength", "maxLength",
            "minimum", "maximum", "exclusiveMinimum", "exclusiveMaximum", "multipleOf");
    // Claude 구조화 출력의 minItems 허용 최댓값 (0, 1만 지원)
    private static final int STRICT_MAXIMUM_MIN_ITEMS = 1;

    private AiResponseSchemaConverter() {
    }

    public static JsonNode toJsonSchema(String geminiSchemaJson) {
        try {
            return toJsonSchema(OBJECT_MAPPER.readTree(geminiSchemaJson));
        } catch (Exception e) {
            throw new IllegalStateException("response schema json parse failed", e);
        }
    }

    public static JsonNode toJsonSchema(JsonNode geminiSchema) {
        if (geminiSchema.isArray()) {
            ArrayNode converted = OBJECT_MAPPER.createArrayNode();
            geminiSchema.forEach(element -> converted.add(toJsonSchema(element)));
            return converted;
        }
        if (!geminiSchema.isObject()) {
            return geminiSchema;
        }
        ObjectNode converted = OBJECT_MAPPER.createObjectNode();
        for (Map.Entry<String, JsonNode> field : geminiSchema.properties()) {
            String key = field.getKey();
            JsonNode value = field.getValue();
            if (GEMINI_PROPERTY_ORDERING_KEY.equals(key) || GEMINI_NULLABLE_KEY.equals(key)) {
                continue;
            }
            if ("type".equals(key) && value.isTextual()) {
                converted.put(key, value.asText().toLowerCase());
            } else if ("properties".equals(key) && value.isObject()) {
                ObjectNode properties = converted.putObject(key);
                value.properties().forEach(property -> properties.set(property.getKey(), toJsonSchema(property.getValue())));
            } else {
                converted.set(key, toJsonSchema(value));
            }
        }
        if (geminiSchema.path(GEMINI_NULLABLE_KEY).asBoolean(false) && converted.path("type").isTextual()) {
            String type = converted.path("type").asText();
            converted.putArray("type").add(type).add("null");
        }
        return converted;
    }

    /**
     * Gemini 응답 스키마 > Claude 구조화 출력(output_config.format)용 JSON Schema (#1232)
     * 규칙 3개: 모든 object 에 additionalProperties false, 지원 안 하는 제약 키 제거, minItems 1 초과 > 1
     */
    public static JsonNode toStrictJsonSchema(String geminiSchemaJson) {
        JsonNode strictSchema = toJsonSchema(geminiSchemaJson);
        applyStrictRules(strictSchema);
        return strictSchema;
    }

    /** 스키마 노드 1개에 strict 규칙 적용 > 하위 스키마(properties 값, items, anyOf·allOf 원소, $defs 값)로 재귀 */
    private static void applyStrictRules(JsonNode schema) {
        if (!(schema instanceof ObjectNode schemaObject)) return;
        STRICT_UNSUPPORTED_KEYS.forEach(schemaObject::remove);
        if (schemaObject.path("minItems").asInt(0) > STRICT_MAXIMUM_MIN_ITEMS) {
            schemaObject.put("minItems", STRICT_MAXIMUM_MIN_ITEMS);
        }
        if (isObjectType(schemaObject)) {
            schemaObject.put("additionalProperties", false);
        }
        // properties·$defs 는 이름 > 스키마 맵 (키 자체는 스키마 키워드가 아님)
        for (String schemaMapKey : new String[]{"properties", "$defs", "definitions"}) {
            schemaObject.path(schemaMapKey).forEach(AiResponseSchemaConverter::applyStrictRules);
        }
        applyStrictRules(schemaObject.path("items"));
        for (String schemaListKey : new String[]{"anyOf", "allOf"}) {
            schemaObject.path(schemaListKey).forEach(AiResponseSchemaConverter::applyStrictRules);
        }
    }

    /** type 이 object(또는 [object, null]) 이거나 properties 가 있는 스키마 */
    private static boolean isObjectType(ObjectNode schemaObject) {
        JsonNode type = schemaObject.path("type");
        if (type.isTextual()) return "object".equals(type.asText());
        if (type.isArray()) {
            for (JsonNode typeName : type) {
                if ("object".equals(typeName.asText())) return true;
            }
        }
        return schemaObject.has("properties");
    }
}
