---
type: decision
id: DEC-0362
created: 2026-11-30
reviewed: null
topics: [ai]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0568-claude-explanation-refusal-empty-structured-output]]", "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]", "[[DEC-0267-ai-retry-fallback-by-error-kind]]", "[[DEC-0187-claude-provider-by-model-prefix]]", "[[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]"]
---

# DEC-0362: Claude 응답이 거절·토큰 상한·빈 본문이면 HTTP 200이어도 실패로 기록해 다음 연결(Gemini)로 넘기고, 해설 생성은 모든 연결이 실패하면 같은 순서를 다시 돌지 않는다

## 문제 정의 (Context)
`ClaudeClient`가 `stop_reason`을 보지 않아 거절(출력 0토큰, HTTP 200)을 성공으로 기록했고, 다음 연결 Gemini로 넘어가지 않았다 (GitHub #1232).

## 결정 (Decision)
- 쓸 수 없는 응답 3가지 = 실패: `stop_reason` 거절(`CLAUDE_REFUSAL_*`), 토큰 상한(`CLAUDE_MAX_TOKENS`, JSON 잘림), 빈 본문(`CLAUDE_EMPTY`). `AiProviderException`으로 던져 다음 연결로 넘긴다.
- AI 서버 `llm_client.py`도 같은 실패 판정.
- `ChoiceSetExplanationGenerator`: 호출 실패는 이미 모든 연결을 돈 결과라 같은 연결 순서를 반복하지 않고 바로 FAILED.

## 검토한 대안 (Alternatives)
논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 거절이 대체 연결로 이어지고, 실패가 빨리 확정된다.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
`server/PQL-Domain-AI/.../client/ClaudeClient.java`·`AiProviderException.java`, `ChoiceSetExplanationGenerator`, `ai/src/clients/llm_client.py`. `stop_reason` 확인을 빼면 같은 장애 재발(리포트 주의사항). LLM 재시도 범위(연결 실패·429)는 [[DEC-0267-ai-retry-fallback-by-error-kind]] 그대로.

## 출처 (References)
- GitHub #1232 리포트 댓글 「핵심 구현」·「주의사항」(PR #1237)
