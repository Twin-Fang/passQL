"""src.clients.llm_schema
Gemini 응답 스키마 > JSON Schema 변환 (Claude 구조화 출력, OpenAI JSON 지시 공통)
Spring AiResponseSchemaConverter 와 같은 규칙
"""
from typing import Any

# Gemini 스키마 전용 키 (JSON Schema 에 없음 > 제거)
GEMINI_ONLY_SCHEMA_KEYS = ("propertyOrdering",)
# Claude 구조화 출력이 거부(400)하는 제약 키 > strict 변환 때 제거 (개수·길이·범위는 호출한 쪽 검증이 봄)
STRICT_UNSUPPORTED_KEYS = ("maxItems", "minLength", "maxLength", "minimum", "maximum",
                           "exclusiveMinimum", "exclusiveMaximum", "multipleOf")
# Claude 구조화 출력의 minItems 허용 최댓값 (0, 1만 지원)
STRICT_MAXIMUM_MIN_ITEMS = 1


def to_json_schema(gemini_schema: Any) -> Any:
    """Gemini 응답 스키마(type 대문자, nullable) > JSON Schema (type 소문자, null 허용 type 배열)"""
    if isinstance(gemini_schema, list):
        return [to_json_schema(element) for element in gemini_schema]
    if not isinstance(gemini_schema, dict):
        return gemini_schema
    json_schema = {}
    for key, value in gemini_schema.items():
        if key in GEMINI_ONLY_SCHEMA_KEYS or key == "nullable":
            continue
        if key == "type" and isinstance(value, str):
            json_schema[key] = value.lower()
        elif key == "properties" and isinstance(value, dict):
            json_schema[key] = {name: to_json_schema(child) for name, child in value.items()}
        else:
            json_schema[key] = to_json_schema(value)
    if gemini_schema.get("nullable") is True and isinstance(json_schema.get("type"), str):
        json_schema["type"] = [json_schema["type"], "null"]
    return json_schema


def to_strict_json_schema(gemini_schema: Any) -> Any:
    """
    Gemini 응답 스키마 > Claude 구조화 출력(output_config.format)용 JSON Schema (#1232)
    규칙 3개: 모든 object 에 additionalProperties false, 지원 안 하는 제약 키 제거, minItems 1 초과 > 1
    """
    strict_schema = to_json_schema(gemini_schema)
    _apply_strict_rules(strict_schema)
    return strict_schema


def _apply_strict_rules(schema: Any) -> None:
    """스키마 노드 1개에 strict 규칙 적용 > 하위 스키마(properties 값, items, anyOf·allOf 원소, $defs 값)로 재귀"""
    if not isinstance(schema, dict):
        return
    for key in STRICT_UNSUPPORTED_KEYS:
        schema.pop(key, None)
    if isinstance(schema.get("minItems"), int) and schema["minItems"] > STRICT_MAXIMUM_MIN_ITEMS:
        schema["minItems"] = STRICT_MAXIMUM_MIN_ITEMS
    if _is_object_type(schema):
        schema["additionalProperties"] = False
    # properties·$defs 는 이름 > 스키마 맵 (키 자체는 스키마 키워드가 아님)
    for schema_map_key in ("properties", "$defs", "definitions"):
        for child in (schema.get(schema_map_key) or {}).values():
            _apply_strict_rules(child)
    _apply_strict_rules(schema.get("items"))
    for schema_list_key in ("anyOf", "allOf"):
        for child in schema.get(schema_list_key) or []:
            _apply_strict_rules(child)


def _is_object_type(schema: dict[str, Any]) -> bool:
    """type 이 object(또는 [object, null]) 이거나 properties 가 있는 스키마"""
    schema_type = schema.get("type")
    if isinstance(schema_type, str):
        return schema_type == "object"
    if isinstance(schema_type, list):
        return "object" in schema_type
    return "properties" in schema
