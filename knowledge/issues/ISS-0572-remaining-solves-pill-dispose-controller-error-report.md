---
type: completion-report
id: ISS-0572
created: 2026-12-01
topics: [practice, billing]
status: resolved
resolves: "[[ISS-0572-remaining-solves-pill-dispose-controller-error]]"
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1246#issuecomment-7283960655"
---

# ISS-0572 완료 리포트: 알약 컨트롤러를 initState 에서 생성

GitHub #1246 리포트 댓글 기준. PR #1247, 배포 PR #1250.

## 해결 방법
`remaining_solves_pill.dart`: 컨트롤러·애니메이션을 `late final` 지연 생성 > `initState` 생성. 사용 여부와 관계없이 생성·해제 짝이 맞음.

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- 재현 위젯 테스트(null 크레딧으로 그린 뒤 닫기): 수정 전 `EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK` > 수정 후 통과. 임시 테스트라 커밋 안 함.
- `flutter analyze` 이슈 없음, `flutter test` 199개 통과.

## 재발 방지
`dispose()`에서 해제하는 `AnimationController`는 `late final` 지연 생성으로 두지 않는다.

## 교훈
조건부로 안 그리는 위젯이 화면을 닫을 때만 오류를 내면 지연 생성 필드가 `dispose()`에서 처음 만들어지는지 먼저 본다.
