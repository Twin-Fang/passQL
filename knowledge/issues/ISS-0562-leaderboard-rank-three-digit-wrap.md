---
type: issue
id: ISS-0562
created: 2026-11-29
topics: [design-system, progress-stats]
symptoms: ["순위 숫자 두 줄", "100위 이상 줄바꿈", "14 / 2", LeaderboardRow, "순위 칸 32px 고정"]
root_cause: "LeaderboardRow 순위 칸이 SizedBox(width: PassqlSpacing.xxl) 32px 고정이라 세 자리 이상 숫자가 들어가지 않았다"
status: resolved
resolution: "[[ISS-0562-leaderboard-rank-three-digit-wrap-report]]"
related: ["[[ISS-0562-leaderboard-rank-three-digit-wrap-report]]", "[[ISS-0559-ranking-total-daily-counter-recommendation]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1210"
---

# ISS-0562: 오늘의 세트 순위 100위 이상이면 내 순위 숫자가 두 줄로 갈라짐

GitHub #1210. #1200 렌더 캡처 QA 중 발견.

## 증상
- 오늘의 세트 결과 순위에서 142위가 「14 / 2」처럼 두 줄로 갈라짐. 1234위도 같음.

## 재현 조건
내 순위 100위 이상(세 자리 이상)인 오늘의 세트 결과 화면.

## 근본 원인
`app/lib/presentation/pages/daily_set/daily_set_result_page.dart > LeaderboardRow` 순위 칸 고정 폭 32px.
