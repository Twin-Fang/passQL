---
type: completion-report
id: ISS-0569
created: 2026-11-30
topics: [practice, design-system]
status: resolved
resolves: "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]"
related: ["[[DEC-0364-solving-stem-recall-pinned-bar]]", "[[DEC-0365-memo-pen-top-bar-draggable-pill-toolbar]]", "[[DEC-0366-first-encounter-one-time-feature-tips]]", "[[DEC-0367-code-block-continuation-plus-two-proportional-indent]]", "[[DEC-0360-code-block-hanging-prefix-one-third-cap]]", "[[ISS-0473-solving-memo-pen-toggle-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1233#issuecomment-7278500530"
---

# ISS-0569 완료 리포트: 문제 다시 보기 고정 줄, 상단 펜 + 알약 도구 막대, 첫 만남 말풍선, 코드 이어 쓰기 +2칸·비례 축소

GitHub #1233 리포트 댓글 기준. PR #1241 (앱만).

## 해결 방법
- **문제 다시 보기**: `question_stem_recall_overlay.dart`(신규) — 지문이 화면 밖이면 상단에 「문제 + 질문 한 줄」 고정, 누르면 그 자리에서 지문 펼침, 보기는 계속 선택 가능. 일반 풀이(`question_solving_body.dart`)·챕터 풀이에만 — [[DEC-0364-solving-stem-recall-pinned-bar]].
- **메모**: 펜을 상단 바(`memo_toggle_button.dart`), 도구 막대는 끌어 옮기는 작은 알약(`memo_toolbar.dart`), 하단 펜·상시 안내 토스트 제거(`passql_memo_scope.dart`·`passql_memo_canvas.dart`). 모의고사·잠금 화면도 상단 펜 — [[DEC-0365-memo-pen-top-bar-draggable-pill-toolbar]].
- **기능 안내**: 디자인 시스템 `PassqlTipAnchor`(신규) + `solving_feature_tip.dart`, 본 기록 `StorageKeys` — [[DEC-0366-first-encounter-one-time-feature-tips]].
- **SQL 표시**: `PassqlCodeBlock` 이어 쓰기 +2칸, 가장 깊은 줄 > 한 줄 폭 1/3이면 비례 축소, 측정에 자간 반영 — [[DEC-0367-code-block-continuation-plus-two-proportional-indent]]. `sql_display_format.dart`(신규)로 직접 실행해보기 한 줄 정답 SQL을 화면에서만 절 단위 줄바꿈(실행 SQL·서버 데이터 불변).

## 근본 원인 (확정)
이슈 노트 참조. 자간 누락은 측정 폭이 실제보다 좁아 끝 글자 잘림·엉뚱한 줄바꿈의 원인.

## 검증
- `flutter analyze` 이슈 없음, `flutter test` 199개 통과.
- 시뮬레이터 라이트·다크, 폭 360·411, 글자 10·13 전후 캡처(리포트).

## 재발 방지
- 메모 중 보기 선택 차단은 유지(펜 그리다 오선택 방지).
- 1/3 기준과 +2칸은 맞물린 값 — 하나만 바꾸면 이어진 줄과 다음 절 깊이가 다시 겹침.
- 줄바꿈 측정 스타일 = 렌더 스타일. 자간·글꼴을 바꾸면 측정도 확인.

## 남은 것
- 버그 후보(범위 밖): `remaining_solves_pill.dart:33,48` 컨트롤러 지연 생성 > dispose 때 `deactivated ancestor` 오류 가능.
- 웹 풀이 화면은 리포트에 언급 없음.

## 교훈
"보며 고르기" 문제는 시트·분할보다 같은 시야를 지키는 고정 줄이 맞다(시안 3개 비교).
