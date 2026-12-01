---
type: decision
id: DEC-0378
created: 2026-12-01
reviewed: null
topics: [practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0577-lock-screen-battery-step-app-screen-samsung-step]]", "[[ISS-0577-lock-screen-battery-step-app-screen-samsung-step-report]]", "[[DEC-0314-lock-screen-free-reason-pro-detail-continue]]"]
---

# DEC-0378: 잠금화면 배터리 단계는 passQL 앱 배터리 화면을 바로 열고(허용 팝업 없음), 삼성 절전 예외 단계는 두지 않는다

## 문제 정의 (Context)
배터리 단계가 전체 목록을 열어 passQL 을 찾아야 했고, 이미 「제한 없음」인데 삼성 절전 예외 단계가 남아 목록에 passQL 이 나오지 않았다(GitHub #1260, 삼성 실기기 제보).

## 결정 (Decision)
- 배터리 「설정 열기」 = `VIEW_ADVANCED_POWER_USAGE_DETAIL`(`package:com.coldredrice.passql`) > 앱 정보 > 전체 최적화 목록 순 대체.
- 완료 판정은 `PowerManager.isIgnoringBatteryOptimizations` 실제 값(설정 복귀 시 다시 읽음).
- 삼성 절전 예외 단계 삭제. 권한 단계는 3개(다른 앱 위에 표시, 알림, 배터리 사용 제한 없음).
- DEC-0314 의 「삼성 절전 예외: 「추가했어요」를 누를 때만 끝난 것으로 본다」 항목은 이 결정으로 더 이상 적용하지 않는다(DEC-0314 의 나머지는 유지).

## 검토한 대안 (Alternatives)
- **허용 팝업 `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`**: 기각. Google Play 는 앱 핵심 기능이 Doze 로 망가질 때만 허용하고 허용 앱 종류(메신저·통화, 안전, 작업 자동화, 주변기기 연결)에 학습 앱이 없다. 위반은 Device and Network Abuse 정책 대상. 잠금화면 문제는 화면이 켜질 때 떠서 Doze 가 이미 풀려 사유도 약하다.
- **「패스큐엘」 한글 검색 지원**: 기각. 한국어 기기의 앱 이름을 바꿔야 함. 화면을 바로 열어 검색 자체가 불필요.

## 결과 (Consequences)
**긍정**
- 한 번 눌러 바로 「제한 없음」 선택, 완료 표시가 실제 상태와 일치.

**부정**
- 삼성 실기기에서 바로 열기 Intent 동작은 배포 빌드 확인 전(2026-12-01). 안 되면 앱 정보 화면으로 대체.

## 영향 범위 (Scope)
`app/android/.../LockScreenChannel.kt`, `LockScreenPermissions.kt`, `app/lib/.../lock_screen_bridge.dart`, `lock_screen_permission_page.dart`, `lock_screen_permission_step_card.dart`.

## 출처 (References)
- GitHub #1260 리포트 댓글 「왜 이렇게 했나」(PR #1261)
