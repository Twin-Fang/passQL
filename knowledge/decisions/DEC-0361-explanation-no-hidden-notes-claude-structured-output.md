---
type: decision
id: DEC-0361
created: 2026-11-30
reviewed: null
topics: [ai, practice]
status: active
supersedes: DEC-0194
superseded_by: null
related: ["[[ISS-0568-claude-explanation-refusal-empty-structured-output]]", "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]", "[[DEC-0194-explanation-working-notes-evidence-priority]]", "[[DEC-0187-claude-provider-by-model-prefix]]", "[[DEC-0362-claude-unusable-response-is-failure-next-connection]]"]
---

# DEC-0361: 해설 응답 스키마에 비노출 풀이 메모 칸(`workingNotes`)을 두지 않고, Claude는 구조화 출력(`output_config.format` + strict 스키마, 모델 기본 thinking)으로 부른다 — 근거 우선순위·저장 전 검증은 DEC-0194 그대로

## 문제 정의 (Context)
[[DEC-0194-explanation-working-notes-evidence-priority]](#716)가 thinking 대신 스키마 맨 앞에 `workingNotes`를 두었는데, 이 칸이 Claude `reasoning_extraction` 거절을 일으켜 2026-11-23 이후 해설이 0건이었다(출력 0토큰, HTTP 200). 강제 도구 호출이라 거절돼도 빈 `{}`가 남았다 (GitHub #1232).

## 결정 (Decision)
- 해설 스키마·프롬프트·`ChoiceSetExplanation`에서 `workingNotes` 제거. 비노출 추론·메모 칸은 다시 넣지 않는다.
- Claude 구조화 호출은 강제 도구 호출 대신 `output_config.format` + strict JSON Schema. 단계별 사고는 모델 기본 thinking이 맡고, thinking도 출력 토큰을 써서 `max_tokens` +8192.
- Spring `ClaudeClient`와 AI 서버 `claude_client.py` 같은 방식.
- 유지(DEC-0194에서 이어받음): 근거 우선순위 실행 결과 > 검증된 풀이(Oracle 실행 확인) > 생성 근거(참고) > 자체 계산, 고정·AI 세트 메모 라벨, 저장 전 검증과 1회 재시도.
- 일반 `chat()`은 thinking 끈 상태 그대로. `PROMPT_VERSION`은 올리지 않음(저장된 해설 유효).

## 검토한 대안 (Alternatives)
- 강제 도구 호출 유지: 거절 시 빈 `{}`가 남아 검증 거부(리포트). 코드 주석: Opus·Sonnet 5.5가 강제 호출·thinking 끔을 400으로 거부하고, 강제 호출은 thinking을 건너뛰어 풀이 없이 답함(`ClaudeClient`).
- 메모 칸 유지(DEC-0194 방식): 거절 원인이라 버림.
- 그 밖의 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 배포 후 자동 생성 4건 성공(717~874토큰, 3.8~5.3초), 실패 세트 3개 1회에 READY.

**부정**
- thinking 토큰만큼 출력 토큰 비용 증가(쓴 만큼 과금). 메모 칸 대비 정답 근거 정확도 비교는 논의 기록 없음.

## 영향 범위 (Scope)
`server/PQL-Application/src/main/resources/ai-prompts/choice-set-explanation/`, `ChoiceSetExplanation`, `server/PQL-Domain-AI/.../client/ClaudeClient.java`·`AiResponseSchemaConverter.java`, `ai/src/clients/claude_client.py`·`llm_schema.py`·`llm_client.py`. [[DEC-0187-claude-provider-by-model-prefix]]의 "thinking 설정을 넣으면 실패"는 일반 호출 기준이고, 구조화 호출은 모델 기본 thinking을 쓴다.

## 출처 (References)
- GitHub #1232 이슈 본문, 리포트 댓글(PR #1237)
- [[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]
