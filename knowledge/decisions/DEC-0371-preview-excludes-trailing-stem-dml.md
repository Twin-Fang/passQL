---
type: decision
id: DEC-0371
created: 2026-11-30
reviewed: null
topics: [question-bank, practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0571-question-data-audit-registration-checks]]", "[[ISS-0571-question-data-audit-registration-checks-report]]", "[[DEC-0279-stem-table-data-cleanup-after-min-version]]"]
---

# DEC-0371: 문제 데이터 미리보기 표는 샘플 데이터 끝에서부터 지문 DML과 같은 문장이 이어지는 구간을 빼고 계산한다 — 샘플 전체가 지문과 같으면 빼지 않고, 실행용 데이터는 그대로

## 문제 정의 (Context)
실행 순서형 문항은 샘플 끝에 지문 DML을 덧붙여 두어, 미리보기 표가 나중에 넣을 행을 처음부터 보여 풀이를 오도했다(3문항) (GitHub #1236, PR #1243).

## 결정 (Decision)
- 미리보기 계산에서 샘플 끝에서부터 지문 DML과 같은 문장 구간만 제외 > 시작 상태만 보임.
- 샘플 전체가 지문과 같으면 제외하지 않음(시작 데이터를 지문에 보여 주는 개념 문항 보호).
- 실행용 데이터·샌드박스 불변. 문제 상세·모의고사 시험지·결과 같은 기준.

## 검토한 대안 (Alternatives)
- 처음부터 맞추는 규칙: 상관없는 12문항의 표가 비어 버려 끝에서부터로 범위를 좁힘(리포트 「핵심 구현」).

## 결과 (Consequences)
**긍정**
- 활성 1,545문항 중 3문항(60668905·711e66cc·51c33e7b)만 바뀜(EMP 6행 > 5행).

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
`server/PQL-Domain-Question/.../service/SchemaPreviewParser.java`, `QuestionDetailService.java`, `server/PQL-Domain-Submission/.../service/MockExamPaper.java`·`MockExamResultAssembler.java`.

## 출처 (References)
- GitHub #1236 리포트 댓글 「미리보기 표」·「핵심 구현」·「주의사항」, PR #1243 본문
