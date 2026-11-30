---
type: decision
id: DEC-0369
created: 2026-11-30
reviewed: null
topics: [question-bank, admin]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0571-question-data-audit-registration-checks]]", "[[ISS-0571-question-data-audit-registration-checks-report]]", "[[DEC-0228-concept-ai-only-rewritten-as-curated]]", "[[DEC-0158-new-questions-concept-only-curated]]", "[[DEC-0141-curated-only-oracle-verified-choices]]"]
---

# DEC-0369: 개념 문제(`CONCEPT_ONLY`)는 검증된 고정 보기(`CURATED_ONLY`)로만 등록되게 서버가 막는다 — 단건 등록·가져오기·편집 전환 모두, 기존 AI 개념 보기 문항의 데이터·출제는 그대로

## 문제 정의 (Context)
AI 개념 보기(일회성) 경로는 AI가 표시한 정답을 그대로 믿어 정답 키 오류(CROSS JOIN 사례)·작성 중간 글이 들어왔다. [[DEC-0228-concept-ai-only-rewritten-as-curated]]는 `AI_ONLY` 개념 문제 49개를 고정 보기로 다시 썼지만 "등록 화면에서 개념형 + `AI_ONLY` 조합을 막을지는 미결"로 남겼다 (GitHub #1236).

## 결정 (Decision)
- 단건 등록·가져오기: 개념 문제는 `CURATED_ONLY`만 허용(`CuratedChoiceValidator.findConceptPolicyRejectReason`). Oracle 전용 문법으로 `CONCEPT_ONLY` 전환되는 가져오기 항목도 같은 검사.
- 관리자 편집: AI 보기 문제를 개념형으로 바꾸는 우회 차단. 이미 개념형인 기존 문제 편집은 허용.
- 새로 등록하거나 편집으로 바꾸는 경우만 막고, 이미 있는 AI 개념 보기 문항의 데이터와 출제는 그대로.
- DEC-0228의 등록 차단 미결을 이것으로 닫는다. DEC-0228(49개 재작성)·[[DEC-0158-new-questions-concept-only-curated]](신규 경향 문제 고정 보기)과 같은 방향이라 대체가 아니라 관련.

## 검토한 대안 (Alternatives)
- AI 개념 보기 경로에 정답 검증을 붙이기, 경로 제거·비활성화: 이번에 하지 않음, 결정 필요로 남김(리포트 「이번에 하지 않은 것」). 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 정답 검증 없는 경로로 개념 문제가 새로 들어오지 않음.

**부정**
- 기존 AI 개념 보기 문항과 그 생성 경로는 남아 정답 검증 공백이 계속됨(미결).

## 영향 범위 (Scope)
`server/PQL-Domain-Question/.../service/CuratedChoiceValidator.java`, `QuestionGenerateService.java`, `QuestionImportItemValidator.java`, `QuestionService.java`, 관리자 등록 화면·가이드(`question-single-guide.md`, `question-bulk-guide.md`).

## 출처 (References)
- GitHub #1236 리포트 댓글 「개념 문제는 고정 보기만」·「핵심 구현」·「남은 확인 필요」 3(PR #1242, 커밋 0034a4c4)
