---
type: decision
id: DEC-0374
created: 2026-12-01
reviewed: null
topics: [practice, design-system]
status: active
supersedes: DEC-0364
superseded_by: null
related: ["[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse]]", "[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse-report]]", "[[DEC-0364-solving-stem-recall-pinned-bar]]", "[[DEC-0365-memo-pen-top-bar-draggable-pill-toolbar]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]"]
---

# DEC-0374: 「문제」 고정 줄은 묻는 문장이 화면 위로 사라지면 띄우고, 펼친 지문 위에도 메모 층을 두며, 제출하면 펼친 지문을 자동으로 접는다 — 고정 줄·제자리 펼침·적용 범위는 DEC-0364 그대로

## 문제 정의 (Context)
[[DEC-0364-solving-stem-recall-pinned-bar]](#1233)은 "지문이 화면 밖이면" 고정 줄을 붙인다고 정했고 구현은 「남은 지문이 화면 높이 30% 미만」 기준이었다. 표·SQL + 짧은 보기 문항에서는 묻는 문장이 이미 사라져도 줄이 거의 안 떴고, 펼친 지문 위에 메모가 안 되며, 펼친 채 제출하면 결과가 좁게 보였다 (GitHub #1253, 시뮬레이터 검수).

## 결정 (Decision)
- 표시 조건: 묻는 문장(첫 질문 문장, 없으면 첫 문단)이 화면 위로 완전히 사라지면 「문제 + 질문 한 줄」 줄 고정. 30% 기준 폐기.
- 누르면 그 자리에서 지문 펼침, 보기는 계속 보이고 선택 가능(DEC-0364 유지). 펼친 지문 아래 끝 32px 페이드, 다크에서 펼친 동안 경계선 1px.
- 펼친 지문 안에 별도 메모 층. 지문·보기 획은 문항 하나로 묶어 되돌리기·메모 표시 공유. 접으면 획 숨김, 다시 펼치면 그대로.
- 제출하면 펼친 지문 자동 접기.
- 고정 줄 적용: 일반 풀이·챕터 풀이, 모의고사 제외(DEC-0364 유지). 모의고사 화면은 제출 상태 전달·메모 묶음 변경이 함께 들어갔으나 고정 줄 도입 여부는 리포트에 명시 없음.

## 검토한 대안 (Alternatives)
- 남은 지문 30% 기준(DEC-0364 구현): 지문 길이에 따라 묻는 문장이 안 보여도 줄이 안 떠 대체(리포트 「핵심 구현」).
- 그 밖의 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 지문 길이와 무관하게 "무엇을 묻는지 안 보일 때" 정확히 표시. 펼친 지문에도 메모, 채점 결과가 좁아지지 않음.

**부정**
- 되돌리기 순서가 두 층을 합친 순서라 층별 되돌리기는 안 됨. `question_stem_recall_overlay.dart` 341줄로 300줄 기준 초과(분리 미룸).

## 영향 범위 (Scope)
`app/lib/presentation/widgets/question/question_stem_recall_overlay.dart`, `stem_blocks.dart`, `stem_text.dart`, `question_solving_body.dart`, `pages/mock_exam/mock_exam_solving_page.dart`, `design/components/passql_memo_controller.dart`, `design/components/passql_fading_bottom_scroll.dart`, `design/tokens/passql_size.dart`. 웹은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1253 리포트 댓글 「핵심 구현」·「주의사항」(PR #1254)
