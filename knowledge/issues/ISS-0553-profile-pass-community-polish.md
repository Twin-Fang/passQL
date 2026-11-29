---
type: issue
id: ISS-0553
created: 2026-11-29
topics: [billing, progress-stats, community]
symptoms: ["보너스 카드 눌러도 반응 없음", "광고 보기 +5", "비교표 모의고사 1회 체험 불일치", "새 보기 줄 이름", "프로필 결제 영역 먼저", "크레딧 상세 중복", "토론 최신 경향 빈 목록 잠금 권유", FittedBox, "큰 글자 다시 작아짐", "만료일 시험일 남은 날 중복", "혜택 타일 색 제각각", "구간 제목 아이콘 타일"]
root_cause: "보너스 카드가 동작에 연결되지 않았고, 비교표 문구가 실제 무료 범위와 어긋났으며, 같은 정보를 여러 구간이 반복 표시했다"
status: resolved
resolution: "[[ISS-0553-profile-pass-community-polish-report]]"
related: ["[[ISS-0553-profile-pass-community-polish-report]]", "[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0354-benefit-tiles-single-color]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1185"
---

# ISS-0553: 프로필, 이용권, 커뮤니티 다듬기 — 보너스 카드, 비교표, 중복 표시

GitHub #1185. 앱 전체 점검(2026-11-29) 프로필·결제·커뮤니티 영역.

## 증상
- 프로필 「광고 보기 +5」 등 보너스 카드가 버튼처럼 보이는데 눌러도 반응 없음.
- 이용권 비교표 모의고사 무료 「1회 체험」이 실제(무료 기출 무제한)와 다름, 「새 보기」 등 줄 이름이 낯섦.
- 프로필이 기록보다 결제 영역을 먼저 보여 줌, 크레딧 상세가 크레딧 시트와 겹침.
- 토론 최신 경향 빈 목록이 무료에게 잠긴 화면을 권함.
- 큰 글자에서 `FittedBox`로 글자가 다시 작아짐, 비교표 줄 높이 고정.
- 가격 표기 섞임, 만료일·시험일·남은 날 중복, 구간 제목마다 아이콘 타일, 혜택 타일 색 제각각.

## 재현 조건
무료·PRO 계정으로 프로필 탭, 이용권 시트, 토론 최신 경향(빈 목록), 큰 글자 설정.

## 조사 기록
- 2026-11-29: 혜택 타일 색은 기존 결정 DEC-0211 을 대체하기로 함([[DEC-0354-benefit-tiles-single-color]]).

## 근본 원인
보너스 카드 동작 미연결, 비교표 문구와 실제 무료 범위 불일치, 정보 중복 표시.
