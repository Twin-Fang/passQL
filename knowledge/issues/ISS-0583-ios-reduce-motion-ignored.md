---
type: issue
id: ISS-0583
created: 2026-12-22
topics: [design-system]
symptoms: ["iOS 동작 줄이기 무시", "reduceMotion", "disableAnimations", "PassqlMotion.isReduced"]
root_cause: "Flutter 3.50 은 iOS 동작 줄이기를 reduceMotion 으로 전달하는데 disableAnimations 만 확인했다"
status: resolved
resolution: "[[ISS-0583-ios-reduce-motion-ignored-report]]"
related: []
source: "https://github.com/Twin-Fang/passQL/issues/1303"
---

# ISS-0583: iOS 동작 줄이기를 켜도 연출이 재생됨

GitHub #1303 (원본: 이슈 본문). 원인: Flutter 3.50 은 iOS 동작 줄이기를 reduceMotion 으로 전달하는데 disableAnimations 만 확인했다.
