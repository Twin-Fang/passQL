---
type: issue
id: ISS-0554
created: 2026-11-29
topics: [ops-infra, design-system]
symptoms: ["앱 시작 최대 4초 대기", app_launch_gate_routing.dart, app_config_providers.dart, "웹 첫 로딩 firebase/auth", react-markdown, LegalModal, "Pretendard 10MB", "app_router.dart 605줄", "passql_reward_celebration.dart 525줄", StemText, "정규식 build 마다 생성"]
root_cause: "첫 화면 전에 앱 설정을 서버에서 받아 판정했고, 웹 로그인이 무거운 모듈을 정적 import 했으며, 글꼴이 전체 정적 TTF였다"
status: resolved
resolution: "[[ISS-0554-app-web-performance-launch-font-split-report]]"
related: ["[[ISS-0554-app-web-performance-launch-font-split-report]]", "[[DEC-0358-app-start-cached-app-config]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1186"
---

# ISS-0554: 성능 다듬기 — 앱 시작 대기, 웹 첫 로딩, 글꼴 크기, 큰 파일 분리

GitHub #1186 (앱·웹). 앱 전체 점검(2026-11-29) 성능·코드 상태 중 화면 묶음과 겹치지 않는 것.

## 증상
- 앱 시작: 첫 화면 전에 앱 설정을 서버에서 받아 최대 4초 기다림(`main.dart`, `app_launch_gate_routing.dart`, `app_config_providers.dart`).
- 웹: 로그인 페이지가 firebase/auth·react-markdown 을 첫 로딩에 끌고 와 홈 첫 로딩에도 실림.
- 앱 크기: Pretendard 정적 TTF 4개 약 10MB.
- 500줄 넘는 파일: `app_router.dart` 605줄, `passql_reward_celebration.dart` 525줄.
- 지문 파싱(`StemText`)과 코드 블록 정규식을 build 마다 다시 만듦.

## 재현 조건
느린 네트워크에서 앱 콜드 스타트, 웹 홈 첫 로딩 번들 확인.

## 조사 기록
- 2026-11-29: 점검 차단(점검 모드·강제 업데이트) 동작은 유지해야 해서 저장된 설정으로 즉시 판정 + 뒤에서 갱신 방식을 택함([[DEC-0358-app-start-cached-app-config]]).

## 근본 원인
시작 경로의 동기 네트워크 대기, 정적 import, 전체 글꼴.
