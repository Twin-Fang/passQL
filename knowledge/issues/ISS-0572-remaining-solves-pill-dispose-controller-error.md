---
type: issue
id: ISS-0572
created: 2026-12-01
topics: [practice, billing]
symptoms: ["남은 크레딧 알약 화면 닫을 때 오류", "dispose 에서 컨트롤러 생성", "deactivated ancestor", "프로 회원 크레딧 null", RemainingSolvesPill, "late final AnimationController"]
root_cause: "RemainingSolvesPill 의 튀는 연출 컨트롤러가 late final 지연 생성이라, 크레딧 null(프로 회원)로 한 번도 안 쓰이면 dispose() 에서 처음 만들어져 떨어져 나가는 화면의 ticker 로 생성됐다"
status: resolved
resolution: "[[ISS-0572-remaining-solves-pill-dispose-controller-error-report]]"
related: ["[[ISS-0572-remaining-solves-pill-dispose-controller-error-report]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1246"
---

# ISS-0572: 남은 크레딧 알약이 있는 화면을 닫을 때 애니메이션 컨트롤러 오류

GitHub #1246. #1233 작업 중 발견한 버그 후보([[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]] 「남은 것」).

## 증상
크레딧 값이 null(프로 회원 등)인 상태로 풀이 화면을 닫으면 debug 빌드에서 오류. 화면 변화는 없음.

## 재현 조건
프로 회원으로 풀이 화면 진입 > 닫기.

## 근본 원인
`app/lib/presentation/widgets/practice/remaining_solves_pill.dart` `_controller`가 `late final` 지연 생성. 크레딧 null이면 알약을 안 그려 컨트롤러가 미사용 > `dispose()`에서 첫 생성.
