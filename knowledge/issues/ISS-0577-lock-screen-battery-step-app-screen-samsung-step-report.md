---
type: completion-report
id: ISS-0577
created: 2026-12-01
topics: [practice]
status: resolved
resolves: "[[ISS-0577-lock-screen-battery-step-app-screen-samsung-step]]"
related: ["[[DEC-0378-lock-screen-battery-step-opens-app-battery-screen]]", "[[DEC-0314-lock-screen-free-reason-pro-detail-continue]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1260#issuecomment-7300347664"
---

# ISS-0577 완료 리포트: 배터리 단계는 passQL 앱 배터리 화면을 바로 열고, 삼성 절전 예외 단계 제거

GitHub #1260 리포트 댓글 기준. PR #1261, v1.157.5 배포(Android·iOS·서버·AI·웹 성공).

## 해결 방법
- **바로 열기**: `LockScreenChannel.kt` 배터리 열기 = `android.settings.VIEW_ADVANCED_POWER_USAGE_DETAIL`(data `package:com.coldredrice.passql`) > 실패 시 앱 정보 > 전체 최적화 목록 순 — [[DEC-0378-lock-screen-battery-step-opens-app-battery-screen]].
- **삼성 단계 제거**: `LockScreenPermissions.kt`·`lock_screen_bridge.dart` 삼성 여부·삼성 절전 설정 열기 삭제, `lock_screen_permission_step_card.dart` 권장 배지·건너뛰기·「추가했어요」 확인 대기 삭제.
- **단계 3개**: `lock_screen_permission_page.dart` 다른 앱 위에 표시, 알림, 배터리 사용 제한 없음(설명 「열리는 화면에서 제한 없음을 골라 주세요」).
- **한글 검색**: 변경 없음. 앱 이름 자체를 바꿔야 해서 안 함, 화면을 바로 열어 검색이 필요 없어짐.

## 검증
- 에뮬레이터(Android 16): Intent 가 passQL 「앱 배터리 사용량」 화면을 바로 엶. 최적화 선택 > `dumpsys deviceidle whitelist` 에서 빠짐, 제한 없음 > 들어감 — 앱이 읽는 값과 같은 원본.
- `flutter analyze` 무이슈, `flutter test` 199개 통과, `flutter build apk --debug` 성공.

## 주의사항
- 삼성 실기기에서 이 Intent 가 앱 배터리 화면을 여는지는 배포 빌드로 확인 필요. 안 열리면 앱 정보 화면이 열림.

## 교훈
결과를 읽을 수 없는 설정 단계를 사용자 확인 버튼으로 채우면 「들어갔다 나오면 완료」로 보인다. 읽을 수 있는 값으로 대신할 수 있으면 단계를 없앤다.
