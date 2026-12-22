---
type: completion-report
id: ISS-0583
created: 2026-12-22
topics: [design-system]
status: resolved
resolves: "[[ISS-0583-ios-reduce-motion-ignored]]"
related: []
source: "https://github.com/Twin-Fang/passQL/issues/1303"
---

# ISS-0583 완료 리포트: iOS 동작 줄이기를 켜도 연출이 재생됨

## 해결 방법
`PassqlMotion.isReduced`(`passql_motion.dart`)가 `disableAnimations` 또는 `reduceMotion` 이면 참을 돌려줌. PR #1304, 릴리스 1.162.0.

## 근본 원인 (확정)
Flutter 3.50 은 iOS 동작 줄이기를 reduceMotion 으로 전달하는데 disableAnimations 만 확인했다.

## 재발 방지
연출 생략 판정은 `PassqlMotion.isReduced` 만 쓴다. iOS 시뮬레이터는 `ReduceMotionEnabled` 설정으로 재현한다.

## 교훈
시뮬레이터에서 글자 크기·동작 줄이기를 바꿔 직접 확인한다.
