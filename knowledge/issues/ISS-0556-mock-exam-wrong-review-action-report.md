---
type: completion-report
id: ISS-0556
created: 2026-11-29
topics: [practice, progress-stats]
status: resolved
resolves: "[[ISS-0556-mock-exam-wrong-review-action]]"
related: ["[[DEC-0357-mock-exam-wrong-review-action-separate]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1197#issuecomment-7256437147"
---

# ISS-0556 완료 리포트: 처방 버튼을 「틀린 문항 다시 보기」(해설 화면 틀린 문항 필터)로, 버튼 종류 REVIEW_MOCK_EXAM_WRONG 신설

GitHub #1197 리포트 댓글 기준. PR #1204, 배포 PR #1209.

## 해결 방법
- 처방 버튼 문구 「틀린 문항 다시 보기」: 그 회차 해설 화면을 틀린 문항 필터로 첫 틀린 문항부터 엶.
- 서버 버튼 종류 `REVIEW_MOCK_EXAM_WRONG` 추가(통계 AI 분석 `REVIEW_WRONG` 동작 유지), API 계약·웹 타입·앱 모델 갱신 — [[DEC-0357-mock-exam-wrong-review-action-separate]].
- 해설 경로 `wrongOnly=true`, 필터 전환 시 보던 문항 유지.
- 공지 상세 이전 화면 판정을 공용 `isPreviousRouteLocation`으로.

## 근본 원인 (확정)
버튼 종류 공유로 모의고사 처방이 모의고사 답안을 읽지 않는 오답 노트로 보냈다.

## 재발 방지
- 다음 행동 버튼은 이동 대상의 데이터 출처가 다르면 종류를 나눈다.

## 교훈
- "오답" 류 버튼은 그 오답이 어느 저장소(일반 제출 vs 모의고사 답안)에 있는지부터 확인한다.
