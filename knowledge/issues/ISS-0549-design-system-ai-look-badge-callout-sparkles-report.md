---
type: completion-report
id: ISS-0549
created: 2026-11-29
topics: [design-system]
status: resolved
resolves: "[[ISS-0549-design-system-ai-look-badge-callout-sparkles]]"
related: ["[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0353-pro-chip-text-only-sparkles-ai-only]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1181#issuecomment-7255714975"
---

# ISS-0549 완료 리포트: 배지 테두리·기본 아이콘, 강조 상자 원형 아이콘, PRO 칩 반짝임 제거와 아이콘 사전

GitHub #1181 리포트 댓글 기준. PR #1188, 배포 PR #1196(5개 대상 성공).

## 해결 방법
- `passql_badge.dart`: 테두리 제거(옅은 바탕 + 글자색), 기본 아이콘은 AI(반짝임)·최신 경향(불꽃, 새 종류 `latestTrend`)만.
- `passql_callout.dart`: 원형 아이콘 제거(`icon` 인자는 호환용으로만 남김, 2차 #1201에서 정리).
- `passql_plan_chip.dart`: PRO 칩 글자만 — [[DEC-0353-pro-chip-text-only-sparkles-ai-only]].
- AI 가 아닌 곳 반짝임 3곳 > 자물쇠·외울 것 아이콘.
- `passql_semantic_icons.dart`(새): 뜻 > 아이콘 사전 12종.
- `design_system_rules_test.dart`: 화면 반짝임은 AI 기능 7곳만, 강조 상자 화면당 1개.

## 근본 원인 (확정)
부품 기본값의 3중 장식, 뜻 > 아이콘 원본 부재.

## 재발 방지
- 규칙 테스트가 화면의 `CupertinoIcons.sparkles`(AI 컴포넌트 외)와 화면당 강조 상자 2개 이상을 막는다.
- 새 아이콘은 `PassqlSemanticIcons`에 뜻을 먼저 등록하고 화면은 사전만 쓴다.

## 교훈
- 화면이 아니라 부품 기본값에서 장식이 오는 경우가 많다. AI 티 점검은 부품부터 본다.
