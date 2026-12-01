---
type: decision
id: DEC-0373
created: 2026-12-01
reviewed: null
topics: [ai, question-bank]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0574-concept-ai-choice-answer-cross-verification]]", "[[ISS-0574-concept-ai-choice-answer-cross-verification-report]]", "[[DEC-0369-concept-questions-curated-only-enforced]]", "[[DEC-0228-concept-ai-only-rewritten-as-curated]]", "[[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]"]
---

# DEC-0373: AI 개념 보기 경로는 유지하고, 생성 직후 정답 표시·근거를 숨긴 별도 AI 풀이를 한 번 더 돌려 정답 키가 같을 때만 저장한다

## 문제 정의 (Context)
[[DEC-0369-concept-questions-curated-only-enforced]](#1236)은 새 개념 문제를 고정 보기로만 받게 막았지만, 기존 AI 개념 보기(`CONCEPT_ONLY` + `AI_ONLY`, 일회성 `AI_RUNTIME`) 경로는 AI 표시 정답을 검증 없이 저장하는 공백이 미결로 남았다. [[DEC-0228-concept-ai-only-rewritten-as-curated]]의 49개 재작성 원인도 같은 정답 오류였다 (GitHub #1251).

## 결정 (Decision)
- 사용자 결정(2026-12-01) "유지하고 검증만 추가": 경로를 끄지 않는다.
- 보기 세트 생성 > 내용 검사 > 별도 AI 호출에 문제 본문 + 보기 키·본문만 전달(정답 표시·근거·힌트 숨김) > 두 정답 키 일치 시에만 저장.
- 불일치·판정 불가·호출 실패는 같은 길: 세트 버림 > 기존 3회 한도 안 재생성 > 끝내 실패면 기존 실패 처리.
- 검증 응답은 `answerChoiceKey`·`reason` 2칸, 추론 칸 없음([[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]). 모델은 개념 보기 생성 프롬프트 모델, 온도 0.

## 검토한 대안 (Alternatives)
- 경로를 끄고 고정 보기만 사용, 지금 그대로 유지: 사용자가 "유지하고 검증만 추가"를 고름(2026-12-01 사용자 결정, 이슈 본문). 대안별 탈락 이유는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- AI 개념 보기의 정답 키 오류가 저장 전에 걸러짐. 기존 AI 개념 보기 문항이 다시 생겨도 안전망 역할.

**부정**
- 세트마다 AI 호출 1회 추가(정상 2회, 최악 6회), 사용자 대기 경로라 보기 표시가 몇 초 늘어남.
- 두 호출이 같은 방향으로 틀리면 통과함 — 논의 기록 없음.
- 2026-12-01 운영 기준 이 경로를 타는 활성 문항 0개(`CONCEPT_ONLY` + `AI_ONLY` 0, 고정 보기 없는 개념 문항 0) > 현재는 실제 동작 없는 안전망.

## 영향 범위 (Scope)
`server/PQL-Domain-Question/.../service/ConceptAnswerVerifier.java`, `ChoiceSetGenerationService.java`, `src/main/resources/ai-prompts/concept-answer-verification/`. 실전·연습 재사용 세트 없을 때, 고정 세트 없는 대체 생성, 관리자 재생성.

## 출처 (References)
- GitHub #1251 본문(사용자 결정), 리포트 댓글 「핵심 구현」·「주의사항」(PR #1252), 운영 데이터 확인 댓글
