---
type: completion-report
id: ISS-0574
created: 2026-12-01
topics: [ai, question-bank]
status: resolved
resolves: "[[ISS-0574-concept-ai-choice-answer-cross-verification]]"
related: ["[[DEC-0373-concept-ai-choice-independent-second-solve]]", "[[DEC-0369-concept-questions-curated-only-enforced]]", "[[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1251#issuecomment-7294521137"
---

# ISS-0574 완료 리포트: 개념 보기 생성 직후 별도 AI 풀이로 정답 키 교차 검증, 일치할 때만 저장

GitHub #1251 리포트 댓글 기준. PR #1252, 7차 배포 PR #1255.

## 해결 방법
- `server/PQL-Domain-Question/.../service/ConceptAnswerVerifier.java`(신규): 문제 본문 + 보기 키·본문만 넘겨 정답 키를 다시 받고 생성 키와 비교.
- `ai-prompts/concept-answer-verification/system-instruction.md`·`response-schema.json`(신규): 응답 2칸(`answerChoiceKey`, `reason`).
- `ChoiceSetGenerationService.java`: 내용 검사 뒤 정답 검증. 불일치·판정 불가(빈 키·없는 키)·호출 실패 > 세트 버림 > `ChoiceSetAttemptRunner` 3회 한도 안 재생성 > 끝내 실패면 기존 실패 처리.
- 모델 = `GENERATE_CHOICE_SET_CONCEPT` 프롬프트 모델, 온도 0. 새 PromptKey·마이그레이션·ErrorCode 없음.
- 로그: `[concept choice verify] passed/rejected ... generated=C verified=B reason=key mismatch attempt=1/3`.
- 결정: [[DEC-0373-concept-ai-choice-independent-second-solve]].

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- `:PQL-Domain-Question:test` 50개, `:PQL-Web:test` 41개 통과(`ConceptAnswerVerifierTest` 3개 신규).
- 배포 후 Spring·AI 컨테이너 healthy, ERROR 없음.
- 운영 데이터(2026-12-01): 활성 `CONCEPT_ONLY` + `AI_ONLY` 0개, 활성 `CONCEPT_ONLY` 중 고정 보기(ADMIN_CURATED, OK) 없는 문항 0개 > 지금은 이 경로를 타는 문항이 없어 실제 AI 검증 로그 확인 대상 없음(안전망).

## 재발 방지
- 검증 응답 스키마에 추론·메모 칸을 넣지 않는다(#1232, [[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]).
- 호출 증가: 정상 1 > 2회, 최악 3 > 6회. 사용자 대기 경로라 보기 표시가 몇 초 늘어남(미리 만들어 두는 장치 없음).

## 남은 것
- `ai_call_log`에서 검증 호출이 해설과 같은 endpoint로 묶여 기능별 구분 안 됨.
- 그런 문항이 생기면(관리자 재생성 포함) `[concept choice verify]` 로그로 후속 확인.

## 교훈
AI가 정답을 표시하는 생성은 정답 표시·근거를 숨긴 독립 풀이와 키를 맞춰 본 뒤 저장한다.
