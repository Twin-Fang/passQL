---
type: decision
id: DEC-0366
created: 2026-11-30
reviewed: null
topics: [design-system, practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]", "[[DEC-0345-home-welcome-sheet-only-when-daily-set-solvable]]", "[[DEC-0302-first-run-sheets-today-steps-notification-preview]]"]
---

# DEC-0366: 풀이 화면 기능 안내는 순서형 코치마크 대신, 기능을 처음 만나는 자리에서 말풍선을 한 번만 띄운다(기기에 본 기록 저장) — 디자인 시스템 `PassqlTipAnchor`

## 문제 정의 (Context)
메모 등 풀이 화면 기능을 알려 주는 곳이 없었다. 요구: 한 번에 다 보여 주지 않고, 건너뛰기 가능, 한 번 본 안내는 다시 띄우지 않음 (GitHub #1233 범위 추가 2).

## 결정 (Decision)
- 기능(메모, 문제 다시 보기)을 처음 만나는 그 자리에서 대상 위젯 옆 말풍선 1회.
- 본 기록은 기기 저장(`StorageKeys`). 다시 띄우지 않음.
- 부품은 디자인 시스템 `PassqlTipAnchor`, 문구·노출 조건은 `solving_feature_tip.dart`.

## 검토한 대안 (Alternatives)
- 순서형 코치마크: 안내 여러 개를 한 번에 띄우고 #1157 홈 환영 시트와 겹쳐 쓰지 않음.

## 결과 (Consequences)
**긍정**
- 안내가 하나씩, 필요한 순간에만 뜸. 다른 화면도 같은 부품으로 붙일 수 있음.

**부정**
- 기기 저장이라 기기를 바꾸거나 앱을 재설치하면 다시 뜰 수 있음(저장 위치에서 추론, 리포트에 서술 없음).

## 영향 범위 (Scope)
`app/lib/presentation/design/components/passql_tip_anchor.dart`, `design.dart` 내보내기, `widgets/question/solving_feature_tip.dart`, `core/storage/storage_keys.dart`.

## 출처 (References)
- GitHub #1233 범위 추가 2 댓글, 리포트 댓글 「핵심 구현」(PR #1241)
