---
type: issue
id: ISS-0557
created: 2026-11-29
topics: [home]
symptoms: ["홈 구간 10개", "첫 행동 묻힘", "홈 출제 경향 중복", "홈 토론 중복", "홈 공부 팁 중복", "홈 추천 문제", "내용은 적게 원칙 어긋남"]
root_cause: "홈에 다른 탭과 같은 기능 구간(출제 경향·토론·공부 팁·학습 현황)이 이중으로 쌓여 늘 보이는 구간이 최대 10개였다"
status: resolved
resolution: "[[ISS-0557-home-three-core-sections-report]]"
related: ["[[ISS-0557-home-three-core-sections-report]]", "[[DEC-0355-home-three-always-visible-sections]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1198"
---

# ISS-0557: 홈 구간 줄이기 — 핵심만 남기고 중복 구간은 각 탭으로

GitHub #1198. 앱 전체 다듬기 2차(1차에서 미룬 항목).

## 증상
- 홈 구간이 최대 10개(인사, 다음 할 일, 공지, 가답안, 오늘의 세트, 더 풀기, 출제 경향, 추천, 공부 팁, 토론, 광고)라 "내용은 적게" 원칙과 어긋나고 첫 행동이 묻힘.
- 같은 기능이 홈과 해당 탭에 이중으로 있음(출제 경향 = 문제 탭, 토론 = 토론 탭, 공부 팁 = 학습 가이드).

## 재현 조건
앱 홈 진입 후 끝까지 스크롤.

## 조사 기록
- 2026-11-29: 기존 홈 순서 결정 DEC-0191 을 대체하기로 함(사용자 "추천안으로 처리") — [[DEC-0355-home-three-always-visible-sections]].

## 근본 원인
기능이 추가될 때마다 홈에 구간을 덧붙였고, 탭 간 역할 중복을 정리하지 않았다.
