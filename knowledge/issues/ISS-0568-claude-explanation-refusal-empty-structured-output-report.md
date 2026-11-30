---
type: completion-report
id: ISS-0568
created: 2026-11-30
topics: [ai, practice]
status: resolved
resolves: "[[ISS-0568-claude-explanation-refusal-empty-structured-output]]"
related: ["[[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]", "[[DEC-0362-claude-unusable-response-is-failure-next-connection]]", "[[DEC-0363-failed-explanation-user-retry-after-cooldown]]", "[[DEC-0194-explanation-working-notes-evidence-priority]]", "[[DEC-0267-ai-retry-fallback-by-error-kind]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1232#issuecomment-7278651825"
---

# ISS-0568 완료 리포트: 비노출 메모 칸 제거 + Claude 구조화 출력, 거절·상한·빈 응답은 실패로 대체 연결, 실패 세트 다시 시도 복구

GitHub #1232 리포트 댓글 기준. PR #1237, 5차 배포 PR #1240.

## 해결 방법
- **스키마·프롬프트**: `ai-prompts/choice-set-explanation/response-schema.json`·`system-instruction.md`·`ChoiceSetExplanation`에서 `workingNotes` 제거 — [[DEC-0361-explanation-no-hidden-notes-claude-structured-output]].
- **Spring `ClaudeClient`**: 강제 도구 호출 > `output_config.format` + strict 스키마(`AiResponseSchemaConverter`), 모델 기본 thinking, `max_tokens` +8192. `stop_reason` 거절·상한·빈 응답을 `AiProviderException`(`CLAUDE_REFUSAL_*`, `CLAUDE_MAX_TOKENS`, `CLAUDE_EMPTY`)으로 — [[DEC-0362-claude-unusable-response-is-failure-next-connection]].
- **AI 서버**: `ai/src/clients/claude_client.py`·`llm_schema.py`·`llm_client.py` 같은 방식.
- **재생성**: `ChoiceExplanationService` 실패 20초 뒤 사용자 조회 1회로 다시 맡음(`FAILED_RETRY_COOLDOWN_SECONDS = 20`), `QuestionChoiceSetRepository` 맡기 조건 추가, `ChoiceSetExplanationGenerator`는 실패 시 같은 연결 순서 재시도 생략 — [[DEC-0363-failed-explanation-user-retry-after-cooldown]].

## 근본 원인 (확정)
이슈 노트 「근본 원인」 4가지. 운영 근거: 해설 11-23 이후 0건, `claude:chatStructured` 전부 출력 0토큰.

## 검증
- `ClaudeClientTest` 거절·상한·빈 응답, `ai/tests/test_llm_client.py` 갱신.
- 배포 후(2026-11-30 21:3x): 실패 세트 3개 초기화 > 자동 생성 4건 성공(717~874토큰, 3.8~5.3초), 3개 모두 1회에 READY. 실패 세트 891개 초기화 후 차례로 재생성 중.

## 재발 방지
- 스키마에 비노출 추론·메모 칸을 다시 넣지 않는다(같은 거절 재발).
- `stop_reason` 확인을 빼지 않는다(거절이 성공으로 기록, 대체 연결 안 탐).
- `PROMPT_VERSION` 그대로(저장된 해설 유효). 일반 `chat()`은 thinking 끈 상태 유지.

## 남은 것
- 작업 스레드 대기열(4스레드, 대기 50) 분리, 프롬프트 캐싱 미적용.
- 891개 재생성 끝날 때까지 `question_choice_set.explanation_status` 분포, `ai_call_log` `completion_token_count > 0` 확인.

## 교훈
"성공인데 빈 값"이면 HTTP 상태가 아니라 `stop_reason`·출력 토큰 수부터 본다.
