---
type: completion-report
id: ISS-0560
created: 2026-11-29
topics: [design-system]
status: resolved
resolves: "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]"
related: ["[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0358-app-start-cached-app-config]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1201#issuecomment-7256444046"
---

# ISS-0560 완료 리포트: PassqlAsyncSwitcher 공통화, 화면 아이콘 사전 이전, 강조 상자 icon 정리

GitHub #1201 리포트 댓글과 PR #1208 본문 기준(https://github.com/Twin-Fang/passQL/pull/1208). 배포 PR #1209.

## 해결 방법
- 공통 `PassqlAsyncSwitcher`(로딩·오류·내용 페이드) + 실패 문구 함수 `loadFailureMessageOf`, 화면 10개 이전, 페이지 목록 4곳은 문구 함수.
- 화면 아이콘을 `PassqlSemanticIcons` 사전으로, 오답 아이콘 통일.
- 강조 상자 `icon:` 호출부 정리(남은 3곳은 `@Deprecated`), 「내 선택」 배지 손가락 아이콘 제거.
- 빈 상태 보조 링크를 주 버튼 바로 아래로(`secondaryActionLabel`).
- 강제 업데이트·점검 화면이 저장된 판정을 즉시 사용(스토어 버튼 바로 표시) — [[DEC-0358-app-start-cached-app-config]].
- 프로필 난이도 정답률 줄바꿈 위젯, AI 분석 카드 글자 제목으로 통일.

## 근본 원인 (확정)
공통 부품 부재, 1차 규칙의 호출부 미적용, 강제 업데이트 화면이 저장된 판정을 쓰지 않음.

## 재발 방지
- 새 화면의 로딩·오류 전환은 `PassqlAsyncSwitcher`를 쓴다. 아이콘은 사전만.

## 교훈
- 부품 규칙(1차)과 호출부 이전(2차)을 나누면 그 사이 남은 사본 목록을 이슈로 꼭 남긴다.
