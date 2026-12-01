---
type: completion-report
id: ISS-0575
created: 2026-12-01
topics: [practice, design-system]
status: resolved
resolves: "[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse]]"
related: ["[[DEC-0374-recall-bar-on-question-sentence-hidden-memo-collapse]]", "[[DEC-0375-code-block-overflow-line-alignment-space-collapse]]", "[[DEC-0364-solving-stem-recall-pinned-bar]]", "[[DEC-0367-code-block-continuation-plus-two-proportional-indent]]", "[[DEC-0365-memo-pen-top-bar-draggable-pill-toolbar]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1253#issuecomment-7294521554"
---

# ISS-0575 완료 리포트: 묻는 문장 기준 「문제」 줄, 펼친 지문 메모 층, 제출 시 접기, 아래 끝 페이드, 넘치는 줄만 정렬 공백 축소

GitHub #1253 리포트 댓글 기준. PR #1254, 7차 배포 PR #1255.

## 해결 방법
- **「문제」 줄·펼친 지문** (`question_stem_recall_overlay.dart`): 묻는 문장(첫 질문 문장, 없으면 첫 문단)이 화면 위로 완전히 사라지면 표시, 30% 기준 삭제. 위치는 `stem_blocks.dart`·`stem_text.dart`가 알려 줌. 펼친 지문 안 별도 메모 층, 제출 시 자동 접기(`question_solving_body.dart`·`mock_exam_solving_page.dart`가 제출 상태 전달) — [[DEC-0374-recall-bar-on-question-sentence-hidden-memo-collapse]].
- **메모 묶음** (`passql_memo_controller.dart`): 지문 층·보기 층 획을 문항 하나로 관리(되돌리기 순서 = 두 층 합친 순서). 접으면 획 숨김, 다시 펼치면 그대로.
- **페이드·경계**: 디자인 시스템 `passql_fading_bottom_scroll.dart`(신규) 아래 끝 32px, 끝까지 내리면 사라짐. 다크에서 펼친 동안 경계선 0.5 > 1px. 토큰 2개 `passql_size.dart`.
- **SQL 표시**: `passql_code_block.dart` 넘치는 줄만 정렬용 연속 공백 > 한 칸(따옴표 안 제외), `choice_item_card.dart` SQL 보기 카드 한 줄 SQL을 화면에서만 절 단위 표시 — [[DEC-0375-code-block-overflow-line-alignment-space-collapse]].

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- `flutter analyze` 이슈 없음, `flutter test` 199개 통과.
- iPhone 18 Pro(iOS 27) 폭 411 라이트 전후 캡처 4쌍(리포트).

## 재발 방지
- 정렬 공백 축소는 넘치는 줄에만. 모든 줄에 적용하면 맞춘 정렬이 깨지고, 따옴표 안 공백은 데이터.
- 복사·실행 SQL은 원문 그대로, 표시만 절 단위.

## 남은 것
- `question_stem_recall_overlay.dart` 258 > 341줄로 300줄 기준 초과. 다음에 판정·펼친 패널·메모 층으로 분리 검토.
- 웹 풀이 화면은 리포트에 언급 없음.

## 교훈
"보며 고르기" 보조 UI의 표시 조건은 남은 높이 비율이 아니라 사용자가 잃는 정보(묻는 문장)가 보이는지로 잡는다.
