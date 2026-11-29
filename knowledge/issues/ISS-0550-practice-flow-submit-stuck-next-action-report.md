---
type: completion-report
id: ISS-0550
created: 2026-11-29
topics: [practice]
status: resolved
resolves: "[[ISS-0550-practice-flow-submit-stuck-next-action]]"
related: ["[[DEC-0352-app-wide-polish-standards]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1182#issuecomment-7256407114"
---

# ISS-0550 완료 리포트: 제출 상태 복원, 결과 주 버튼 「이어 풀기」, 나가기 「닫기」 통일

GitHub #1182 리포트 댓글 기준. PR #1190, 배포 PR #1196.

## 해결 방법
- 결과 화면에서 돌아오면 제출 상태 복원.
- 단건 결과 주 버튼 「다음 문제 풀기」, 챕터·오늘의 세트·랜덤 요약 「이어 풀기」(공통 `ContinueSolvingButton`), 나가기는 「닫기」(`ResultActionLabels`).
- 평균 시간은 실제로 푼 문항만, 응원 문구 > 사실 한 줄.
- 잠금화면 실패 안내 + 다시 시도, OX 빈 상태 랜덤 풀기·PRO로 보기, 오답 다시 풀기 끝·챕터 중간 나가기 요약, 0개는 빈 상태.
- 제출마다 하던 학습 현황 갱신을 화면을 벗어날 때 1번으로.

## 근본 원인 (확정)
성공 경로에서 `isSubmitting` 미복원, 결과·빈 상태 화면의 다음 행동 부재.

## 재발 방지
- 결과 버튼 문구는 `ResultActionLabels`, 이어 풀기는 `ContinueSolvingButton` 한 곳에서만.

## 교훈
- 로딩 플래그는 성공·실패 공통으로 되돌린다.
