---
type: decision
id: DEC-0372
created: 2026-11-30
reviewed: null
topics: [ai, question-bank]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0571-question-data-audit-registration-checks]]", "[[ISS-0571-question-data-audit-registration-checks-report]]", "[[DEC-0250-never-store-unvalidated-sql-choice-sets]]", "[[DEC-0277-no-dash-middle-dot-server-cleaner]]", "[[DEC-0368-result-table-choices-json-rows-not-figure]]"]
---

# DEC-0372: AI 생성 보기 세트가 내용 검사(빈 본문, 본문 중복, 형식 규칙 8)에 걸리면 저장하지 않고 그 시도 안에서 다시 생성하고, 줄표·SQL 서식 같은 가벼운 위반은 지금처럼 정리·기록만 한다

## 문제 정의 (Context)
AI 일회성 보기에 이름표만 보기, 「(수정: …)」 같은 작성 중간 글, 앞 번호 중복이 그대로 저장·노출됐다. AI 보기 경로는 보기 내용 기계 검사가 없었다 (GitHub #1236).

## 결정 (Decision)
- `GeneratedChoiceContentRule`: 거부 4개 — 빈 본문, 본문 중복, 이름표만 보기·작성 중간 글·앞 번호 중복(`QuestionFormatRule` 규칙 8과 같은 판정).
- 거부되면 저장하지 않고 같은 시도에서 재생성(`ChoiceSetGenerationService`).
- 줄표·SQL 서식 위반은 기존대로 정리·기록만(`ChoiceSetSaveService`).

## 검토한 대안 (Alternatives)
- 거부(사람에게 넘김): 사람이 고칠 수 없는 경로라 다시 생성을 택함(리포트 「핵심 구현」).

## 결과 (Consequences)
**긍정**
- 형식 결함 보기가 사용자에게 나가지 않음.

**부정**
- 재생성만큼 AI 호출 증가. 정답이 맞는지(개념 보기)는 여전히 검사하지 않음 — [[ISS-0571-question-data-audit-registration-checks-report]] 남은 것.

## 영향 범위 (Scope)
`server/PQL-Domain-Question/.../service/GeneratedChoiceContentRule.java`, `ChoiceSetGenerationService.java`, `QuestionFormatRule.java`.

## 출처 (References)
- GitHub #1236 리포트 댓글 「형식 규칙·생성 검사」·「핵심 구현」(PR #1242)
