---
type: decision
id: DEC-0357
created: 2026-11-29
reviewed: null
topics: [practice, progress-stats]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0556-mock-exam-wrong-review-action]]", "[[ISS-0556-mock-exam-wrong-review-action-report]]", "[[ISS-0552-mock-exam-past-exam-guide-concept-polish]]", "[[DEC-0352-app-wide-polish-standards]]"]
---

# DEC-0357: 모의고사 처방의 틀린 문항 버튼은 새 종류 `REVIEW_MOCK_EXAM_WRONG`(해설 화면 틀린 문항 필터)로 두고, 통계 AI 분석의 `REVIEW_WRONG`(오답 노트)과 나눈다

GitHub #1197.

## 문제 정의 (Context)
모의고사 결과 PRO 처방 「틀린 문제 오답 노트에서 다시 풀기」를 누르면 오답 노트가 열리지만 방금 틀린 모의고사 문항이 없었다. `MockExamNextStepPlanner`는 틀린 문항 3개 이상이면 `REVIEW_WRONG`을 붙이는데, 오답 노트(`WrongNoteService`)는 일반 제출(`SubmissionRepository`)만 읽고 모의고사 답안은 별도 저장이다 (#1197 이슈 본문).

## 결정 (Decision)
- 서버 버튼 종류 `REVIEW_MOCK_EXAM_WRONG`을 추가해 모의고사 처방에 쓴다. 통계 AI 분석의 `REVIEW_WRONG` 동작은 그대로 둔다.
- 버튼 문구는 「틀린 문항 다시 보기」, 누르면 그 회차 해설 화면을 틀린 문항 필터(`wrongOnly=true`)로 첫 틀린 문항부터 연다. 필터를 바꿔도 보던 문항을 유지한다.
- API 계약(`api-contract/openapi.json`)·웹 생성 타입·앱 모델을 같이 갱신한다.
- 원칙: 다음 행동 버튼은 이동 대상의 데이터 출처가 다르면 종류를 나눈다(ISS-0556 리포트 재발 방지).

## 검토한 대안 (Alternatives)
- 이슈 본문의 제안(모의고사 해설 화면 「틀린 문항」 보기로 보내고 문구도 맞춤)을 그대로 채택.
- 오답 노트가 모의고사 답안도 읽게 바꾸는 안: 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 처방 버튼이 방금 틀린 모의고사 문항을 바로 보여 준다.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
- 서버: `server/PQL-Domain-AI/src/main/java/com/passql/ai/constant/AiAnalysisActionType.java`, `server/PQL-Application/src/main/java/com/passql/application/mockexam/MockExamNextStepPlanner.java`, `MockExamControllerDocs.java`.
- 계약·웹: `api-contract/openapi.json`, `client/src/types/generated/openapi.ts`.
- 앱: `app/lib/data/models/progress/ai_stats_analysis.dart`, 모의고사 해설 경로(`wrongOnly`).

## 출처 (References)
- GitHub #1197 리포트: https://github.com/Twin-Fang/passQL/issues/1197#issuecomment-7256437147
- PR #1204, 배포 PR #1209
