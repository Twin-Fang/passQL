---
type: issue
id: ISS-0584
created: 2026-12-28
topics: [billing]
symptoms: ["결제가 확인되면 열려요", "Play 확인 응답 유실", "onVerificationFailed", "pending"]
root_cause: "서버가 소모한 구매는 Play 목록에서 빠지는데, 앱은 확인 응답을 잃으면 Play 목록만 다시 봤다"
status: resolved
resolution: "[[ISS-0584-play-verify-reply-lost-pending-report]]"
related: ["[[cluster-billing]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1424"
---

# ISS-0584: Android 결제 확인 응답을 잃으면 대기 안내가 남음

GitHub #1424 (원본: 이슈 본문). 서버가 이용권을 반영하고 구매를 소모한 뒤 앱이 응답을 못 받으면 앱에 다시 들어올 때까지 "결제가 확인되면 열려요"로 남았다. 돈·이용권 손실은 없다.
