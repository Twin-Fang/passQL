---
type: issue
id: ISS-0577
created: 2026-12-01
topics: [practice]
symptoms: ["잠금화면 배터리 단계 전체 목록에서 passQL 검색", "배터리 제한 없음 바로 안 뜸", "삼성 절전 예외 앱에 추가 목록에 passQL 안 나옴", "들어갔다 나오면 완료로 뜸", "패스큐엘 한글 검색 안 됨", isIgnoringBatteryOptimizations, VIEW_ADVANCED_POWER_USAGE_DETAIL, LockScreenChannel]
root_cause: "배터리 단계가 앱 배터리 화면이 아닌 전체 최적화 목록을 열었고, 결과를 읽을 수 없는 삼성 절전 예외 단계가 「추가했어요」 확인 방식으로 남아 있었다. 배터리 「제한 없음」이면 이미 시스템 예외라 삼성 + 목록에 passQL 이 나오지 않는다"
status: resolved
resolution: "[[ISS-0577-lock-screen-battery-step-app-screen-samsung-step-report]]"
related: ["[[ISS-0577-lock-screen-battery-step-app-screen-samsung-step-report]]", "[[DEC-0378-lock-screen-battery-step-opens-app-battery-screen]]", "[[ISS-0517-lock-screen-free-pro-explanation-continue]]", "[[DEC-0314-lock-screen-free-reason-pro-detail-continue]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1260"
---

# ISS-0577: 잠금화면 배터리 설정을 앱 화면으로 바로 열기, 삼성 절전 예외 단계 정리

GitHub #1260. 사용자 삼성 실기기 제보(캡처 4장).

## 증상
1. 잠금화면 문제 켜기 > 배터리 단계 「설정 열기」가 전체 앱 최적화 목록을 열어 passQL 을 검색해 눌러야 했다.
2. 이미 「제한 없음」인데 삼성 「절전 예외 앱에 추가」 단계가 남았고, + 를 눌러도 목록에 passQL 이 없었다.
3. 설정에 들어갔다 나오기만 하면 완료로 뜨는 것 같다는 의심.
4. 설정 검색에 「패스큐엘」(한글)로는 찾히지 않음.

## 근본 원인
- `LockScreenChannel.kt` 배터리 열기 = 전체 최적화 목록 Intent.
- 삼성 단계는 앱이 결과를 읽을 방법이 없어 「추가했어요」 누르면 완료 처리(DEC-0314). 「제한 없음」은 시스템 절전 예외 목록에 들어가는 설정이라 삼성 목록에서 빠진다.
- 배터리 단계 완료 판정은 원래도 실제 값(`PowerManager.isIgnoringBatteryOptimizations`, 복귀 시 다시 읽음). 「들어갔다 나오면 완료」는 삼성 단계의 동작.
- 설정 검색은 앱 이름(`passQL`)만 찾음.
