---
type: decision
id: DEC-0365
created: 2026-11-30
reviewed: null
topics: [practice, design-system]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]", "[[ISS-0473-solving-memo-pen-toggle-report]]"]
---

# DEC-0365: 메모 펜은 풀이 화면 상단 바에 두고, 도구 막대는 끌어 옮기는 작은 알약으로, 상시 안내 토스트는 없앤다 — 메모 중 보기 선택 차단은 유지

## 문제 정의 (Context)
[[ISS-0473-solving-memo-pen-toggle-report]](#904)의 메모 펜은 맨 밑까지 스크롤해야 보였고, 메모 모드 안내 토스트가 보기를 가리며 하단 도구 막대가 공간을 크게 차지했다. 사용자는 공간을 최소로 쓰는 작은 도구 막대, 끌어서 옮길 수 있는 오버레이, 최소 안내를 요청했다 (GitHub #1233 범위 추가).

## 결정 (Decision)
- 펜 버튼은 상단 바. 일반 풀이·모의고사·잠금 화면 풀이 모두 같은 위치.
- 도구 막대는 끌어 옮기는 작은 알약.
- 하단 펜·상시 안내 토스트 제거.
- 메모 중 보기 선택 차단은 유지(펜으로 그리다 실수로 보기가 눌리는 것 방지).

## 검토한 대안 (Alternatives)
논의 기록 없음(사용자 요청 형태를 그대로 구현).

## 결과 (Consequences)
**긍정**
- 스크롤 위치와 무관하게 펜에 닿고, 도구 막대가 보기를 덜 가림.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
`app/lib/presentation/design/components/memo/memo_toggle_button.dart`·`memo_toolbar.dart`, `passql_memo_scope.dart`, `passql_memo_canvas.dart`, `pages/mock_exam/mock_exam_solving_page.dart`, `widgets/mock_exam/mock_exam_question_view.dart`, `pages/lock_screen/lock_screen_page.dart`, `widgets/lock_screen/lock_screen_top_bar.dart`. 웹 메모(`SolvingMemoBoard`)는 리포트에 언급 없음.

## 출처 (References)
- GitHub #1233 범위 추가 댓글, 리포트 댓글 「메모」·「주의사항」(PR #1241)
