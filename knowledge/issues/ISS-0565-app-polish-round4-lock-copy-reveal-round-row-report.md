---
type: completion-report
id: ISS-0565
created: 2026-11-30
topics: [design-system, concept-learning, billing]
status: resolved
resolves: "[[ISS-0565-app-polish-round4-lock-copy-reveal-round-row]]"
related: ["[[DEC-0352-app-wide-polish-standards]]", "[[DEC-0266-concept-bold-highlight-memorize-section]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1222#issuecomment-7270903452"
---

# ISS-0565 완료 리포트: 잠금 문구에 모의고사 추이, 목록·본문 연출 제거와 PassqlScrollReveal 삭제, 회차 행 둘째 줄 조건

GitHub #1222 리포트 댓글 기준. PR #1227.

## 해결 방법
- 잠금 문구: "AI 분석과 약점, 오답 정리, 모의고사 추이를 봐요".
- 목록·설정 6곳 연출 제거. 개념 본문은 블록 등장과 안쪽 카드 겹친 등장 모두 제거. 진행 자체를 그리는 `PassqlScrollProgress`(DEC-0266·#853)는 유지.
- 첫 문제 축하 화면: 결과 줄 「1행 수정됨」 하나만 등장, 진행 막대 차오름은 진행 표시라 유지.
- 쓰는 곳이 없어진 `PassqlScrollReveal` 부품 삭제(사용자 허락).
- 회차 행 둘째 줄: 마지막 점수가 최고와 다를 때만 「마지막 N점 합격」, 같으면 「N회 응시 | 날짜」.
- 권유형 문구 3곳을 사실 문장으로("오늘의 세트가 N문제 남았어요", "개념부터 다시 보면 돼요", "비교해요").

## 근본 원인 (확정)
공통 기준 적용 뒤 남은 호출부(새 원인 없음).

## 검증
- `flutter analyze` 무이슈, `flutter test` 199개 통과(머지 후 main 동일). 캡처 6장(라이트·다크). 연출 제거는 정지 화면으로 차이 없음.

## 남은 것
- `PassqlReveal`은 온보딩 슬라이드·잠금화면·AI 해설·결과 표에 남김(결과·핵심 숫자 연출).

## 재발 방지
- 스크롤 등장 부품 자체가 없어져 목록·본문에 다시 붙일 수 없음.
