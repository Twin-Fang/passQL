---
type: issue
id: ISS-0549
created: 2026-11-29
topics: [design-system]
symptoms: ["AI 티", PassqlBadge, "배지 테두리", "배지 불꽃 아이콘", PassqlCallout, "강조 상자 원형 아이콘", "강조 상자 4개", PassqlPlanChip, "PRO 칩 반짝임", "sparkles AI 아닌 곳", "오답 아이콘 4종", "아이콘 제각각"]
root_cause: "디자인 시스템 부품 자체가 바탕·테두리·아이콘 3중 장식과 기본 아이콘을 갖고 있었고, 뜻 > 아이콘 원본이 없어 화면마다 아이콘을 따로 골랐다"
status: resolved
resolution: "[[ISS-0549-design-system-ai-look-badge-callout-sparkles-report]]"
related: ["[[ISS-0549-design-system-ai-look-badge-callout-sparkles-report]]", "[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0353-pro-chip-text-only-sparkles-ai-only]]", "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1181"
---

# ISS-0549: 디자인 시스템 AI 티 제거 — 배지, 강조 상자, 반짝임, 아이콘 사전

GitHub #1181. 앱 전체 점검(2026-11-29) 1차 묶음 중 디자인 시스템 부품 몫. 공통 기준: [[DEC-0352-app-wide-polish-standards]].

## 증상
- `PassqlBadge`: 옅은 바탕 + 테두리 + 아이콘 3중 장식. 주황 배지 기본 아이콘이 불꽃이라 '풀이 중'·'지금'·'보통'에도 불꽃이 붙음.
- `PassqlCallout`: 옅은 바탕 + 채운 원형 아이콘 + 색 라벨, 한 화면에 최대 4개 쌓임.
- `PassqlPlanChip` PRO 칩 등 AI 가 아닌 곳에 반짝임 아이콘.
- 같은 뜻에 다른 아이콘(오답 아이콘 4종 등).

## 재현 조건
배지·강조 상자·PRO 칩을 쓰는 모든 화면.

## 조사 기록
- 2026-11-29: 앱 전체 점검의 AI 티 점검에서 부품 단위 원인으로 분류. 부품을 고치면 쓰는 화면 전체에 반영되므로 화면 묶음(#1182~#1185)보다 먼저 처리.

## 근본 원인
부품 기본값이 장식을 겹쳐 넣었고, 뜻 > 아이콘 단일 원본이 없었다.
