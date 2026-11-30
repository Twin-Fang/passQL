"""src.clients.claude_client
Anthropic Claude Messages API 클라이언트 (공유 httpx 경유)
"""
import json
import logging
from typing import Any

from src.clients.llm_schema import to_strict_json_schema
from src.clients.shared_http_client import send_request
from src.clients.token_usage import record_token_usage
from src.core.exceptions import LlmResponseInvalidError
from src.core.external_call_limits import LLM_CALL_TIMEOUT_SECONDS, LOGGED_RESPONSE_TEXT_MAXIMUM_LENGTH

logger = logging.getLogger(__name__)

CLAUDE_MESSAGES_URL = "https://api.anthropic.com/v1/messages"
CLAUDE_API_VERSION = "2023-06-01"
# 구조화 응답은 모델 기본 thinking 사용 > 본문 몫 max_tokens 위에 thinking 몫을 더함 (쓴 만큼만 과금)
STRUCTURED_THINKING_HEADROOM_TOKENS = 8192
# 본문을 쓸 수 없는 stop_reason (거절·토큰 상한)
STOP_REASON_REFUSAL = "refusal"
STOP_REASON_MAX_TOKENS = "max_tokens"
JSON_PARSE_FAILED_DETAIL = "Claude structured 응답 JSON 파싱 실패"


class ClaudeUnusableResponseError(Exception):
    """200 응답이지만 본문을 쓸 수 없음 (거절·토큰 상한·빈 본문) > llm_client 가 다음 연결로 넘김 (#1232)"""


class ClaudeClient:
    """
    Claude Messages API 래퍼 (GeminiClient 와 같은 메서드 모양)

    - chat: 일반 텍스트 응답
    - chat_structured: 구조화 출력(output_config.format) > 본문 JSON dict
    """

    async def _send_messages(self, operation_name: str, api_key: str, request_body: dict[str, Any]) -> dict[str, Any]:
        """Messages API 1건 (HTTP 실패 > CustomError, 원인 HTTPStatusError 는 __cause__)"""
        response = await send_request(
            operation_name,
            "POST",
            CLAUDE_MESSAGES_URL,
            headers={"x-api-key": api_key, "anthropic-version": CLAUDE_API_VERSION},
            json_body=request_body,
            timeout_seconds=LLM_CALL_TIMEOUT_SECONDS,
            is_billed_request=True,
        )
        response_body = response.json()
        usage = response_body.get("usage") or {}
        record_token_usage(usage.get("input_tokens"), usage.get("output_tokens"))
        return response_body

    @staticmethod
    def _build_request_body(
        system_prompt: str, user_prompt: str, model: str, max_tokens: int
    ) -> dict[str, Any]:
        # temperature 미전송: Claude 최신 모델이 파라미터 자체를 거부 (400 deprecated)
        return {
            "model": model,
            "max_tokens": max_tokens,
            "system": system_prompt,
            "messages": [{"role": "user", "content": user_prompt}],
        }

    @staticmethod
    def read_usable_text(response_body: dict[str, Any], model: str) -> str:
        """
        응답 > 본문 text (thinking 블록 제외, text 블록 이어 붙임)
        쓸 수 없는 응답 3가지 > ClaudeUnusableResponseError: 거절(refusal), 토큰 상한(max_tokens, JSON 잘림), 빈 본문
        """
        stop_reason = response_body.get("stop_reason")
        if stop_reason == STOP_REASON_REFUSAL:
            category = (response_body.get("stop_details") or {}).get("category")
            logger.warning(f"[claude call] rejected refusal : model={model}, category={category}")
            raise ClaudeUnusableResponseError(f"refusal (category={category})")
        if stop_reason == STOP_REASON_MAX_TOKENS:
            logger.warning(f"[claude call] rejected max_tokens : model={model}")
            raise ClaudeUnusableResponseError("max_tokens")
        text = "".join(
            block.get("text", "") for block in response_body.get("content", []) if block.get("type") == "text"
        )
        if not text.strip():
            logger.warning(f"[claude call] rejected empty : model={model}, stop_reason={stop_reason}")
            raise ClaudeUnusableResponseError("empty")
        return text

    async def chat(
        self, api_key: str, system_prompt: str, user_prompt: str, model: str, temperature: float, max_tokens: int
    ) -> str:
        """일반 텍스트 응답 (text 블록 이어 붙임, 쓸 수 없는 응답 > ClaudeUnusableResponseError)"""
        logger.debug(f"Claude chat: model={model}, max_tokens={max_tokens}")
        request_body = self._build_request_body(system_prompt, user_prompt, model, max_tokens)
        # thinking 끔: 켜져 있으면 thinking 토큰이 max_tokens 를 먼저 써서 본문이 비거나 잘림
        request_body["thinking"] = {"type": "disabled"}
        response_body = await self._send_messages("claude chat", api_key, request_body)
        return self.read_usable_text(response_body, model)

    async def chat_structured(
        self,
        api_key: str,
        system_prompt: str,
        user_prompt: str,
        model: str,
        temperature: float,
        max_tokens: int,
        response_schema: dict[str, Any],
    ) -> dict[str, Any]:
        """
        JSON 강제 응답: 응답 스키마 > strict JSON Schema > output_config.format > text 블록 JSON dict
        도구 강제 호출 대신 구조화 출력: 강제 호출은 thinking 을 건너뛰고 중첩 배열을 문자열로 감싸 보내기도 함 (#1232)
        """
        logger.debug(f"Claude chat_structured: model={model}, max_tokens={max_tokens}")
        request_body = self._build_request_body(
            system_prompt, user_prompt, model, max_tokens + STRUCTURED_THINKING_HEADROOM_TOKENS
        )
        request_body["output_config"] = {
            "format": {"type": "json_schema", "schema": to_strict_json_schema(response_schema)}
        }
        response_body = await self._send_messages("claude chat_structured", api_key, request_body)
        text = self.read_usable_text(response_body, model)
        try:
            return json.loads(text)
        except json.JSONDecodeError as error:
            logger.error(
                f"[claude chat_structured] json parse failed : {error}, "
                f"text={text[:LOGGED_RESPONSE_TEXT_MAXIMUM_LENGTH]}"
            )
            raise LlmResponseInvalidError(JSON_PARSE_FAILED_DETAIL) from error


# 싱글턴
claude_client = ClaudeClient()
