---
type: decision
id: DEC-0370
created: 2026-11-30
reviewed: null
topics: [question-bank]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0571-question-data-audit-registration-checks]]", "[[ISS-0571-question-data-audit-registration-checks-report]]", "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]", "[[DEC-0277-no-dash-middle-dot-server-cleaner]]"]
---

# DEC-0370: 문항 글 정리(CRLF > LF, 앞 빈 줄·끝 공백 제거)는 엔티티 저장 훅(`@PrePersist`/`@PreUpdate`) 한 곳에서 모든 경로에 적용한다

## 문제 정의 (Context)
SQL 보기 끝 빈 줄, CRLF 섞임이 모든 등록·생성 경로로 들어왔다(1차 정리 674보기/171문항). 다섯 경로 모두 저장 전 글 정리가 없었다 (GitHub #1236).

## 결정 (Decision)
- `TextLineNormalizer`(PQL-Common): `toLf`, `toLfTrimmedBlankEdges`(첫 줄 들여쓰기는 유지).
- `Question`: 지문은 LF + 앞뒤 빈 줄·끝 공백 제거, 힌트·스키마 DDL·샘플 데이터·의도·정답 SQL은 LF.
- `QuestionChoiceSetItem`: 보기 본문·근거·해설 LF + 앞 빈 줄·끝 공백 제거.
- 엔티티 훅이라 단건 등록·가져오기·AI 생성·관리자 편집 어느 경로든 같은 정리.

## 검토한 대안 (Alternatives)
논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 새 경로가 생겨도 엔티티를 거치면 자동 적용.

**부정**
- 엔티티를 거치지 않는 벌크 UPDATE·네이티브 쿼리에는 적용 안 됨(운영 데이터 직접 수정 시 따로 정리).

## 영향 범위 (Scope)
`server/PQL-Common/.../util/TextLineNormalizer.java`, `server/PQL-Domain-Question/.../entity/Question.java`·`QuestionChoiceSetItem.java`.

## 출처 (References)
- GitHub #1236 리포트 댓글 「저장 시 정리」·「핵심 구현」·「주의사항」(PR #1242)
