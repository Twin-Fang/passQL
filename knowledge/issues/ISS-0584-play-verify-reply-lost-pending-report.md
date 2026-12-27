---
type: completion-report
id: ISS-0584
created: 2026-12-28
topics: [billing]
status: resolved
resolves: "[[ISS-0584-play-verify-reply-lost-pending]]"
related: ["[[cluster-billing]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1424"
---

# ISS-0584 완료 리포트: Android 결제 확인 응답을 잃으면 대기 안내가 남음

## 해결 방법
서버 확인이 실패하면 결제 창이 열려 있는 동안 등급을 최대 3번(바로, 2초, 4초 뒤) 다시 받고, 등급 응답의 `lastOrderId` 가 이 구매의 주문 번호와 같으면 성공으로 처리한다 (`StorePurchaseService.isAppliedOnServer`, `PlayPurchaseService.onVerificationFailed`).

## 근본 원인 (확정)
서버가 소모한 구매는 Play 보유 목록에서 빠진다. 앱은 그 목록만 다시 봐서 반영된 구매를 찾을 수 없었다.

## 재발 방지
"프로인지"만으로 성공을 판정하지 않는다. 이용 중 연장이 실패해도 프로라서 성공으로 보인다(#1389). 시험 `play_purchase_service_test.dart` 가 두 경우를 막는다.

## 남은 확인
주문 번호가 없는 구매(프로모션 코드 등)는 전처럼 대기로 남고, 앱에 다시 들어오면 풀린다. 실기기 재현은 하지 않았다.
