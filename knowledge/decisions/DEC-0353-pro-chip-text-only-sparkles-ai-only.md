---
type: decision
id: DEC-0353
created: 2026-11-29
reviewed: null
topics: [billing, design-system]
status: active
supersedes: DEC-0286
superseded_by: null
related: ["[[ISS-0549-design-system-ai-look-badge-callout-sparkles]]", "[[ISS-0549-design-system-ai-look-badge-callout-sparkles-report]]", "[[DEC-0286-pass-sheet-comparison-table-price-cards]]", "[[DEC-0284-pass-sheet-plain-copy-small-discount-badge]]", "[[DEC-0059-ai-question-terminology]]", "[[DEC-0352-app-wide-polish-standards]]"]
---

# DEC-0353: PRO 칩은 반짝임 없이 글자만, 반짝임 아이콘은 AI 표시 전용 (이용권 시트의 나머지 결정은 DEC-0286 그대로)

GitHub #1181. 사용자가 "추천안으로 진행"으로 위임.

## 문제 정의 (Context)
꽉 찬 PRO 칩 안의 흰 반짝임 아이콘([[DEC-0284-pass-sheet-plain-copy-small-discount-badge]]에서 정함)이 AI 가 아닌 곳의 반짝임이라 "반짝임 = AI" 뜻([[DEC-0059-ai-question-terminology]])을 흐리고 AI 가 만든 화면처럼 보였다 (2026-11-29 앱 전체 점검).

## 결정 (Decision)
- `PassqlPlanChip` PRO 칩은 반짝임 아이콘 없이 글자만 그린다.
- 반짝임(sparkles)은 AI 기능 표시 전용이다. AI 가 아닌 곳의 반짝임 3곳은 바꾼다: PRO 필요 오류·PRO 분석 잠금 > 자물쇠, 외우는 법 > 외울 것 아이콘.
- 규칙 테스트(`design_system_rules_test.dart`)가 화면의 `CupertinoIcons.sparkles`를 AI 기능 7곳만 허용한다.
- 체인 정리: DEC-0284 는 이미 [[DEC-0286-pass-sheet-comparison-table-price-cards]]로 대체됐고 DEC-0286 이 그 체인의 최신 활성 결정이라 이 결정이 DEC-0286 을 대체한다. DEC-0286 의 내용(무료·프로 비교표, 나란한 가격 카드 + 줄 그은 정가 + `-25%`, 한 색 픽토그램, DEC-0284 에서 남긴 "하루·월 환산·권유 줄·가장 많이 골라요 없음")은 바뀌지 않고 이 결정이 그대로 이어받는다. 바뀌는 것은 DEC-0284 에서 온 "꽉 찬 PRO 칩 안 흰 반짝임"뿐이다.

## 검토한 대안 (Alternatives)
- PRO 칩에 젬 아이콘(`PassqlProIcon`): 기준 문서는 "젬 또는 글자만"을 허용했으나, 보라 바탕 위 그림보다 글자만이 깔끔해서 글자만을 골랐다(#1181 리포트 「왜 이렇게 했나」).
- 그 밖의 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 반짝임이 보이면 AI 기능이라는 뜻이 앱 전체에서 하나로 유지된다.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
- 앱: `app/lib/presentation/design/components/passql_plan_chip.dart`, PRO 필요 오류·PRO 분석 잠금·외우는 법 화면 아이콘, `app/test/architecture/design_system_rules_test.dart`.

## 출처 (References)
- GitHub #1181 리포트: https://github.com/Twin-Fang/passQL/issues/1181#issuecomment-7255714975
- [[ISS-0549-design-system-ai-look-badge-callout-sparkles-report]]
