---
type: issue
id: ISS-0556
created: 2026-11-29
topics: [practice, progress-stats]
symptoms: ["오답 노트에서 다시 풀기 빈 목록", "모의고사 틀린 문항 오답 노트에 없음", MockExamNextStepPlanner, REVIEW_WRONG, WrongNoteService, "모의고사 처방 버튼"]
root_cause: "모의고사 처방이 REVIEW_WRONG(오답 노트) 버튼을 붙였는데, 오답 노트는 일반 문제 제출만 읽고 모의고사 답안은 별도 저장이라 포함되지 않았다"
status: resolved
resolution: "[[ISS-0556-mock-exam-wrong-review-action-report]]"
related: ["[[ISS-0556-mock-exam-wrong-review-action-report]]", "[[DEC-0357-mock-exam-wrong-review-action-separate]]", "[[ISS-0552-mock-exam-past-exam-guide-concept-polish]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1197"
---

# ISS-0556: 모의고사 처방 「오답 노트에서 다시 풀기」를 눌러도 틀린 모의고사 문항이 없음

GitHub #1197 (앱·서버). #1184 작업 중 발견, 앱 전체 다듬기 2차.

## 증상
PRO 모의고사 결과 처방 「틀린 문제 오답 노트에서 다시 풀기」를 누르면 오답 노트가 열리지만 방금 틀린 모의고사 문항이 없다(일반 풀이 기록이 없으면 빈 목록).

## 재현 조건
PRO 계정으로 모의고사 1회 응시, 3문항 이상 틀리게 제출 > 결과 처방 버튼.

## 조사 기록
- 2026-11-29: `MockExamNextStepPlanner`가 틀린 문항 3개 이상이면 `REVIEW_WRONG`(최대 5문제)을 붙임. `WrongNoteService`는 `SubmissionRepository`만 읽음 — 모의고사 답안은 별도 저장.

## 근본 원인
같은 버튼 종류(`REVIEW_WRONG`)를 데이터 출처가 다른 두 곳(통계 AI 분석, 모의고사 처방)이 공유했다.
