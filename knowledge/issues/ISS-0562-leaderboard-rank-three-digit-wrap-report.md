---
type: completion-report
id: ISS-0562
created: 2026-11-29
topics: [design-system, progress-stats]
status: resolved
resolves: "[[ISS-0562-leaderboard-rank-three-digit-wrap]]"
related: ["[[ISS-0559-ranking-total-daily-counter-recommendation]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1210#issuecomment-7256464315"
---

# ISS-0562 완료 리포트: 순위 칸 고정 폭 > 최소 폭

GitHub #1210 리포트 댓글 기준. PR #1212, 배포 PR #1215.

## 해결 방법
- `LeaderboardRow` 순위 칸: 고정 폭 > 최소 폭(`BoxConstraints(minWidth: PassqlSpacing.xxl)`), 숫자 오른쪽 `PassqlSpacing.xs`, `maxLines: 1, softWrap: false`. 고정폭 숫자(`PassqlTypography.tabular`) 유지.

## 왜 이 방법인가
- 1·2자리는 기존 배치 그대로(1위 화면 전후 PNG 바이트 동일, 라이트·다크).
- 세 자리 이상은 숫자 폭만큼 칸이 늘고 그 행만 닉네임이 조금 밀림.
- 버린 대안: `FittedBox` 등 글자 줄이기 — 큰 글씨 설정과 맞지 않음.

## 근본 원인 (확정)
순위 칸 32px 고정.

## 검증
- `flutter analyze` 무이슈, `flutter test` 199개 통과. 142위/234명, 1234위/2000명 전후 캡처.
- 실기기 확인은 3차 배포 빌드로 남음.

## 재발 방지
- 길이가 변하는 숫자 칸은 고정 폭 대신 최소 폭 + 한 줄 고정.
