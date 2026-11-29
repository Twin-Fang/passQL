---
type: decision
id: DEC-0354
created: 2026-11-29
reviewed: null
topics: [design-system, billing]
status: active
supersedes: DEC-0211
superseded_by: null
related: ["[[ISS-0553-profile-pass-community-polish]]", "[[ISS-0553-profile-pass-community-polish-report]]", "[[DEC-0211-benefit-colors-per-benefit]]", "[[DEC-0210-benefit-icons-reuse-app-icons]]", "[[DEC-0352-app-wide-polish-standards]]"]
---

# DEC-0354: 이용권 혜택 아이콘 타일은 혜택마다 다른 색 대신 한 색으로 그린다

GitHub #1185. 사용자가 "추천안으로 진행"으로 위임.

## 문제 정의 (Context)
프로필 구간 제목마다 아이콘 타일이 붙고, 혜택 타일 색이 혜택마다 달라 제각각으로 보였다 (2026-11-29 앱 전체 점검, #1185 이슈 본문). [[DEC-0211-benefit-colors-per-benefit]]은 혜택마다 다른 색조를 유지하기로 했었다.

## 결정 (Decision)
- 혜택 아이콘 타일은 한 색으로 그린다(목록 행 타일 한 색 기준, [[DEC-0352-app-wide-polish-standards]]).
- 프로필 구간 제목에는 아이콘을 달지 않는다.
- 아이콘 모양은 앱에서 같은 기능에 쓰는 아이콘을 그대로 쓴다([[DEC-0210-benefit-icons-reuse-app-icons]] 유지).

## 검토한 대안 (Alternatives)
- 혜택마다 다른 색 유지(DEC-0211): 기준 문서 「제품 결정」에서 한 색으로 바꾸기로 했다. 비교 시안·탈락 이유 논의 기록 없음.
- DEC-0211 이 버린 "전부 보라"가 다시 보라 탑승권 위에서 묻히는지에 대한 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 논의 기록 없음 (앱 전체 통일 외에 적힌 효과 없음).

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
- 앱: `app/lib/presentation/widgets/pro/pro_benefits.dart`, 탑승권 혜택 아이콘 줄, 구매·정보 시트 혜택 줄, 프로필 구간 제목.

## 출처 (References)
- GitHub #1185 리포트: https://github.com/Twin-Fang/passQL/issues/1185#issuecomment-7256418132
- 기준 문서 `docs/superpowers/specs/2026-11-29-app-wide-polish-standards.md` 「제품 결정」(로컬 전용)
