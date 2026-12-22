---
type: completion-report
id: ISS-0581
created: 2026-12-22
topics: [design-system]
status: resolved
resolves: "[[ISS-0581-large-text-fixed-width-layout-break]]"
related: []
source: "https://github.com/Twin-Fang/passQL/issues/1301"
---

# ISS-0581 완료 리포트: 큰 글자에서 시험 일정 날짜, 준비도 고리, 순위표 배치 깨짐

## 해결 방법
날짜 칸(`exam_schedule_timeline.dart`)과 순위 칸(`daily_set_result_page.dart > LeaderboardRow`) 폭에 `MediaQuery.textScalerOf(context).scale(...)` 적용, 고리 안 글자 여백(`home_readiness_body.dart`)에 `PassqlSpacing.xs` 추가. PR #1304, 릴리스 1.162.0.

## 근본 원인 (확정)
글자를 담는 칸 폭이 고정값이고 고리 안 여백이 고리 두께뿐이었다.

## 재발 방지
글자가 들어가는 고정 폭은 글자 배율을 반영한다. 화면 확인은 큰 글자(accessibility-large)도 함께 한다.

## 교훈
시뮬레이터에서 글자 크기·동작 줄이기를 바꿔 직접 확인한다.
