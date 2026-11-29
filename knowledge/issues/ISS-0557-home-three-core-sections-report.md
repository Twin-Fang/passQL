---
type: completion-report
id: ISS-0557
created: 2026-11-29
topics: [home]
status: resolved
resolves: "[[ISS-0557-home-three-core-sections]]"
related: ["[[DEC-0355-home-three-always-visible-sections]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1198#issuecomment-7256438379"
---

# ISS-0557 완료 리포트: 홈 늘 보이는 구간 3개, 출제 경향·공부 팁·토론·학습 현황은 각 탭으로

GitHub #1198 리포트 댓글 기준. PR #1205, 배포 PR #1209.

## 해결 방법
- 늘 보이는 구간 3개: 첫 구간(인사·다음에 할 일·준비도) / 오늘의 세트 / 더 풀기(랜덤 풀기·추천 문제·모의고사·합격 로드맵). 조건부: 공지 배너, 가답안(DEC-0327), 맨 아래 광고 1개.
- 출제 경향·공부 팁 > 문제 탭, 토론 > 토론 탭, 학습 현황 > 프로필 — [[DEC-0355-home-three-always-visible-sections]].
- 추천 문제는 「더 풀기」 행 + 시트(열 때만 요청).
- 홈 첫 표시 요청 4개 감소, 쓰지 않게 된 홈 전용 위젯·Provider 정리.

## 근본 원인 (확정)
탭 간 역할 중복으로 홈 구간이 계속 늘었다.

## 재발 방지
- 홈에 구간을 더하려면 늘 보이는 3구간 기준(DEC-0355)과 충돌 검사를 먼저 한다.

## 교훈
- 홈 첫 표시 속도 문제(DEC-0182)는 구간 자체를 줄이는 것으로도 풀린다 — 추천은 열 때만 요청.
