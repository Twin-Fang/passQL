---
type: completion-report
id: ISS-0553
created: 2026-11-29
topics: [billing, progress-stats, community]
status: resolved
resolves: "[[ISS-0553-profile-pass-community-polish]]"
related: ["[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0354-benefit-tiles-single-color]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1185#issuecomment-7256418132"
---

# ISS-0553 완료 리포트: 보너스 카드 연결, 비교표 실제 범위, 프로필 기록 먼저

GitHub #1185 리포트 댓글 기준. PR #1192, 배포 PR #1196.

## 해결 방법
- 프로필 보너스 카드 연결(광고 보상, 오늘의 세트), 광고 보상 흐름 공통 함수.
- 이용권 비교표 모의고사 「체험 1회 + 기출」/「전체 회차」, 줄 이름 정리.
- 프로필 순서: 기록 먼저, 크레딧은 한 줄 요약(누르면 시트), 이용권·광고는 뒤로.
- 토론 최신 경향 빈 목록 무료는 「문제 풀러 가기」.
- 큰 글자 줄바꿈 공통 위젯, 가격 표기 공통 함수, 만료일·남은 날·시험일 중복 제거.
- 프로필 구간 제목 아이콘 제거, 혜택 아이콘 한 색([[DEC-0354-benefit-tiles-single-color]]), 응원·권유 문구 정리.
- 프로필 새로고침 시 공유 진행 현황도 다시 받기(#1183 연결).

## 근본 원인 (확정)
보너스 카드 동작 미연결, 비교표 문구 불일치, 정보 중복.

## 재발 방지
- 가격 표기는 공통 함수, 큰 글자는 `FittedBox` 대신 줄바꿈 공통 위젯을 쓴다.

## 교훈
- 눌리는 모양의 카드는 반드시 동작을 붙이거나 눌리지 않는 모양으로 바꾼다.
