---
type: decision
id: DEC-0352
created: 2026-11-29
reviewed: null
topics: [design-system]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0549-design-system-ai-look-badge-callout-sparkles]]", "[[ISS-0549-design-system-ai-look-badge-callout-sparkles-report]]", "[[ISS-0550-practice-flow-submit-stuck-next-action]]", "[[ISS-0551-first-run-home-notification-polish]]", "[[ISS-0552-mock-exam-past-exam-guide-concept-polish]]", "[[ISS-0553-profile-pass-community-polish]]", "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]", "[[DEC-0346-callout-no-left-accent-bar]]", "[[DEC-0059-ai-question-terminology]]", "[[DEC-0353-pro-chip-text-only-sparkles-ai-only]]", "[[DEC-0354-benefit-tiles-single-color]]"]
---

# DEC-0352: 앱 전체 다듬기 공통 기준 — 문구·배지·아이콘·강조 상자·연출·다음 행동을 한 기준으로

GitHub #1181~#1185(1차), #1197~#1201(2차). 기준 문서 `docs/superpowers/specs/2026-11-29-app-wide-polish-standards.md`(로컬 전용). 사용자가 "추천안으로 진행"으로 위임.

## 문제 정의 (Context)
2026-11-29 앱 전체 점검에서 AI 가 만든 듯한 티(배지 3중 장식, 화면마다 쌓이는 원형 아이콘 강조 상자, AI 가 아닌 곳의 반짝임, 같은 뜻에 다른 아이콘, 권유·응원 문구)와 끝나는 화면의 막다른 길이 여러 화면에서 나왔다. 화면마다 따로 고치면 다시 어긋나므로 공통 기준 하나가 필요했다.

## 결정 (Decision)
- 문구: 사실을 짧은 명사구나 해요체 한 문장으로. 느낌표는 결과 연출(만점·첫 완료) 한 곳만. "~해 보세요/~볼까요/~드려요" 권유·응원 부연 금지. 화면 부제 기본 없음. 같은 뜻 버튼은 한 단어(나가기 = "닫기").
- 배지: 행 하나에 최대 1개, 값의 오른쪽 끝. 옅은 바탕 + 글자색만(테두리 없음). 아이콘은 AI(반짝임)·최신 경향(불꽃)만. 이미 색으로 보인 값은 배지로 다시 적지 않는다.
- 아이콘: 뜻 > 아이콘 사전 한 곳(`PassqlSemanticIcons`). 반짝임은 AI 전용([[DEC-0059-ai-question-terminology]] 유지, PRO 칩은 [[DEC-0353-pro-chip-text-only-sparkles-ai-only]]). 목록 행 타일은 한 색(강조색, 설정류는 회색, [[DEC-0354-benefit-tiles-single-color]]). 빨강·초록·주황은 상태 표시에만. 구간 제목에는 아이콘을 달지 않는다.
- 강조 상자(`PassqlCallout`): 화면당 최대 1개, 원형 아이콘 없이 라벨 글자만. 안내는 목록 묶음 아래 회색 설명글이 기본. 카드 안 카드 금지, 바탕·테두리·그림자 중 하나만, 왼쪽 세로 선 상자 금지.
- 연출: 화면당 등장 연출 1개(가장 중요한 숫자·결과). 목록·설정·본문·목차는 바로 그린다.
- 화면 구성: "일러스트 + 제목 + 3줄 목록 + 버튼 2개" 템플릿 대신 그림 + 한 줄 + 버튼 하나.
- 간격·둥글기는 토큰만, 정보는 한 번만.
- 다음 행동: 끝나는 화면(결과·완료·빈 상태)마다 주 버튼 하나로 다음 공부를 잇는다. 막다른 길 금지.
- 강제: `design_system_rules_test.dart`가 화면의 반짝임(AI 기능 외)과 화면당 강조 상자 2개 이상을 막는다.

[[DEC-0346-callout-no-left-accent-bar]]과의 관계: 강조 상자의 "왼쪽 원형 의미색 아이콘" 부분만 이 결정이 대신한다. 왼쪽 막대 금지·옅은 의미색 바탕·둥근 모서리와 그 규칙 테스트는 그대로 유효하다(부분 변경이라 supersede 하지 않음).

## 검토한 대안 (Alternatives)
논의 기록 없음 (사용자가 추천안 일괄 위임, 기준 문서에 대안 비교 없음).

## 결과 (Consequences)
**긍정**
- 부품(`PassqlBadge`·`PassqlCallout`·`PassqlPlanChip`)을 고치면 쓰는 화면 전체가 같이 바뀐다(ISS-0549 리포트).
- 규칙 테스트로 반짝임 남용과 강조 상자 누적이 다시 생기지 않는다.

**부정**
- 부품 규칙(1차)과 호출부 이전(2차, #1201) 사이에 남은 사본이 생겼다. `PassqlCallout(icon:)` 남은 3곳은 `@Deprecated`로 둠(ISS-0560 리포트).

## 영향 범위 (Scope)
- 앱 디자인 시스템: `app/lib/presentation/design/components/`(`passql_badge.dart`, `passql_callout.dart`, `passql_plan_chip.dart`, `passql_async_switcher.dart`), `app/lib/presentation/design/passql_semantic_icons.dart`, `app/test/architecture/design_system_rules_test.dart`, `app/.claude/rules/Design.md` 5.6.
- 앱 화면 전반(풀이·홈·모의고사·기출·학습 가이드·개념·프로필·이용권·토론).

## 출처 (References)
- GitHub #1181 리포트: https://github.com/Twin-Fang/passQL/issues/1181#issuecomment-7255714975
- GitHub #1201 리포트: https://github.com/Twin-Fang/passQL/issues/1201#issuecomment-7256444046
- [[ISS-0549-design-system-ai-look-badge-callout-sparkles]], [[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]
