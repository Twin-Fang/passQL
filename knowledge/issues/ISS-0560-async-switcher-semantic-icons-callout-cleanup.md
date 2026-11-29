---
type: issue
id: ISS-0560
created: 2026-11-29
topics: [design-system]
symptoms: ["로딩 오류 전환 코드 13개 화면 복사", AnimatedSwitcher, PassqlStatusView.error, "아이콘 사전 미적용", "오답 아이콘 4종", "PassqlCallout(icon:) 12곳", "배지 직접 아이콘", "빈 상태 보조 링크 멀리 떨어짐", "강제 업데이트 화면 버튼 없이 스토어에서 검색", "난이도 정답률 FittedBox"]
root_cause: "로딩·오류 전환 공통 부품이 없어 화면마다 복사했고, 1차(#1181)에서 만든 아이콘 사전·강조 상자 규칙을 화면 호출부에 아직 옮기지 않았다"
status: resolved
resolution: "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup-report]]"
related: ["[[ISS-0560-async-switcher-semantic-icons-callout-cleanup-report]]", "[[ISS-0549-design-system-ai-look-badge-callout-sparkles]]", "[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0358-app-start-cached-app-config]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1201"
---

# ISS-0560: 로딩·오류 공통 부품과 아이콘 사전 적용, 강조 상자·배지 아이콘 정리

GitHub #1201. 2026-11-29 점검 후속(앱 전체 공통 정리).

## 증상
- 로딩/오류/데이터 전환 코드가 13개 화면에 복사(`AnimatedSwitcher` + `when` + `PassqlStatusView.error`).
- 화면들이 아이콘을 제각각 고름(오답 아이콘 4종 등).
- `PassqlCallout(icon:)` 호출 12곳과 배지에 직접 넣은 아이콘(깃발, 불꽃, 경고, 손가락).
- 빈 상태 화면 보조 링크가 버튼과 멀리 떨어짐.
- 저장된 설정으로 강제 업데이트 화면을 띄운 직후 몇 초간 버튼 없이 "스토어에서 검색"만 보임(#1186 후속).
- 난이도 정답률 `FittedBox`, 통계 AI 분석 카드 구간 모양 불일치(#1185 후속).

## 재현 조건
각 화면 로딩·오류 상태, 저장된 강제 업데이트 판정으로 앱 시작.

## 조사 기록
- 2026-11-29: 1차 부품 정리(#1181) 뒤 화면 호출부 이전을 2차로 묶음.

## 근본 원인
공통 부품 부재와 1차 규칙의 호출부 미적용.
