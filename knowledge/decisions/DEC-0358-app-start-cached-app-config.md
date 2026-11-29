---
type: decision
id: DEC-0358
created: 2026-11-29
reviewed: null
topics: [ops-infra, ci-deploy]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0554-app-web-performance-launch-font-split]]", "[[ISS-0554-app-web-performance-launch-font-split-report]]", "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]", "[[DEC-0307-dev-build-skips-minimum-version]]", "[[DEC-0308-admin-app-operation-single-entry]]"]
---

# DEC-0358: 앱 시작은 기기에 저장된 마지막 앱 설정으로 즉시 판정하고, 새 설정은 뒤에서 받아 차단이 필요하면 다시 이동한다

GitHub #1186, 후속 #1201. 사용자가 "추천안으로 진행"으로 위임.

## 문제 정의 (Context)
첫 화면 전에 앱 설정을 서버에서 받느라 최대 4초를 기다렸다(`main.dart`, `app_launch_gate_routing.dart`, `app_config_providers.dart`) (#1186 이슈 본문).

## 결정 (Decision)
- 마지막 앱 설정을 기기에 저장해 두고, 앱 시작 판정은 그 값으로 즉시 한다.
- 새 설정은 백그라운드에서 받아, 차단(점검·최소 버전)이 필요해지면 그때 다시 이동한다. 점검 차단 동작은 유지한다.
- 저장된 값이 없는 첫 실행만 기존처럼 서버 응답을 최대 4초 기다린다.
- 강제 업데이트·점검 화면도 저장된 판정을 즉시 사용해 스토어 버튼을 바로 보인다(#1201 후속).

## 검토한 대안 (Alternatives)
논의 기록 없음 (이슈 본문 제안을 그대로 채택).

## 결과 (Consequences)
**긍정**
- 두 번째 실행부터 서버 대기 없이 첫 화면이 열린다.

**부정**
- 저장된 판정과 새 설정이 다르면 화면이 한 번 다시 이동한다.
- 저장된 판정으로 강제 업데이트 화면을 띄우면 버튼 정보가 늦게 오는 문제가 있었다 — #1201 에서 저장된 판정을 즉시 쓰도록 정리.

## 영향 범위 (Scope)
- 앱: `app/lib/presentation/providers/app_config_providers.dart`, `app/lib/router/app_launch_gate_routing.dart`, `app/lib/core/storage/storage_keys.dart`, `app/lib/main.dart`, 강제 업데이트·점검 화면.

## 출처 (References)
- GitHub #1186 리포트: https://github.com/Twin-Fang/passQL/issues/1186#issuecomment-7256418928
- GitHub #1201 리포트: https://github.com/Twin-Fang/passQL/issues/1201#issuecomment-7256444046
