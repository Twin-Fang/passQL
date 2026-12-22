---
type: completion-report
id: ISS-0582
created: 2026-12-22
topics: [design-system]
status: resolved
resolves: "[[ISS-0582-entrance-motion-reveal-column]]"
related: []
source: "https://github.com/Twin-Fang/passQL/issues/1302"
---

# ISS-0582 완료 리포트: 설정, 계정, 시험 일정, 순위, 로드맵 화면 순차 등장 연출

## 해결 방법
공통 부품 `PassqlRevealColumn`(`passql_reveal.dart`) 추가, 5개 화면에 적용. 목록은 `SingleChildScrollView` 로 바꿈. PR #1304, 릴리스 1.162.0.

## 근본 원인 (확정)
순차 등장 연출이 온보딩·결과 화면에만 적용돼 있었다.

## 재발 방지
`PassqlRevealColumn` 은 항목을 한 번에 생성한다. 길이가 늘어나는 목록에는 쓰지 않는다.

## 교훈
시뮬레이터에서 글자 크기·동작 줄이기를 바꿔 직접 확인한다.
