---
type: decision
id: DEC-0377
created: 2026-12-01
reviewed: null
topics: [practice, design-system]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table]]", "[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table-report]]", "[[ISS-0342-choice-card-layout-jump-table-font-report]]"]
---

# DEC-0377: 결과 표 보기가 카드 폭을 넘치면 칸 좌우 여백을 12pt에서 최소 8pt까지 줄이고, 그래도 넘치면 가로 스크롤 가장자리에 페이드를 깐다 — 카드 오른쪽 채점 아이콘 자리는 유지

## 문제 정의 (Context)
결과 표 칸 여백이 12pt 고정이라 5열이면 카드 폭을 넘쳐 마지막 열이 잘렸고, 가로 스크롤된다는 표시가 없었다. 카드 오른쪽에 빈 폭이 남아 보였다 (GitHub #1256).

## 결정 (Decision)
- 넘치면 칸 좌우 여백 12 > 최소 8pt로 줄여 맞춤.
- 그래도 넘치면 가로 스크롤 가장자리 페이드(`horizontal_fading_scroll.dart`). 결과: 5열은 끝까지 보이고 7열은 오른쪽이 흐려져 더 있음을 알림.
- 카드 오른쪽 빈 폭은 그대로 — 채점 아이콘 자리(#554, [[ISS-0342-choice-card-layout-jump-table-font-report]]).

## 검토한 대안 (Alternatives)
- 오른쪽 빈 폭을 표에 쓰기: 채점 순간 아이콘이 붙으며 표가 밀려 버림(리포트 「2. 수정」).
- 그 밖의 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 5열 표 잘림 해소, 넘치는 표의 가로 스크롤이 보임. 라이트·다크 확인.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
`app/lib/presentation/widgets/question/result_rows_table.dart`, `app/lib/presentation/widgets/question/horizontal_fading_scroll.dart`. 웹은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1256 리포트 댓글 「2. 넓은 결과 표 잘림」·「주의사항」(PR #1257)
