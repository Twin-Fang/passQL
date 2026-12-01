---
type: issue
id: ISS-0574
created: 2026-12-01
topics: [ai, question-bank]
symptoms: ["AI 개념 보기 정답 키 오류", "AI가 표시한 정답 그대로 저장", "옳지 않은 것인데 옳은 설명이 정답", "CROSS JOIN 정답 오류", "CONCEPT_ONLY AI_ONLY", AI_RUNTIME, ChoiceSetGenerationService]
root_cause: "AI 개념 보기(CONCEPT_ONLY + AI_ONLY, 일회성 AI_RUNTIME 세트) 생성이 AI가 표시한 정답을 검증 없이 저장했다"
status: resolved
resolution: "[[ISS-0574-concept-ai-choice-answer-cross-verification-report]]"
related: ["[[ISS-0574-concept-ai-choice-answer-cross-verification-report]]", "[[DEC-0373-concept-ai-choice-independent-second-solve]]", "[[DEC-0369-concept-questions-curated-only-enforced]]", "[[DEC-0228-concept-ai-only-rewritten-as-curated]]", "[[ISS-0571-question-data-audit-registration-checks]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1251"
---

# ISS-0574: AI 개념 문제 보기 생성에 정답 교차 검증 추가

GitHub #1251 (기능개선, 서버).

## 증상
AI 개념 보기 경로에서 정답 키 오류가 출제됨(예: ce9c83e5 CROSS JOIN, "옳지 않은 것"인데 옳은 설명이 정답, #1225).

## 재현 조건
재사용할 세트가 없는 `CONCEPT_ONLY` + `AI_ONLY` 문항 요청, 고정 세트 없는 개념 문항 대체 생성, 관리자 재생성.

## 조사 기록
- 2026-11-30: [[DEC-0369-concept-questions-curated-only-enforced]](#1236)로 새 개념 문제 등록은 고정 보기만 허용. 기존 AI 개념 보기 문항의 경로와 정답 검증 공백은 미결로 남음.
- 2026-12-01: 사용자 결정 "유지하고 검증만 추가" — [[DEC-0373-concept-ai-choice-independent-second-solve]].

## 근본 원인
AI 생성 정답을 그대로 신뢰하는 저장 경로(`ChoiceSetGenerationService`).
