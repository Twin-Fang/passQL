---
type: issue
id: ISS-0563
created: 2026-11-29
topics: [design-system]
symptoms: ["손수 조립한 로딩 오류 화면 남음", "PassqlCallout icon 인자 남음", "과락 과목 수만큼 강조 상자", "배지 깃발 아이콘", "과락 배지 아이콘", "경향 구간 제목 아이콘 타일", "권유형 문구", "해 보세요", "느낌표", "공지 배너 앞부분 잘림"]
root_cause: "1·2차 다듬기(#1181~#1201)에서 부품·규칙은 만들었지만 일부 화면 호출부와 문서·문구에 옛 방식이 남았다"
status: resolved
resolution: "[[ISS-0563-app-polish-final-async-callout-badge-docs-report]]"
related: ["[[ISS-0563-app-polish-final-async-callout-badge-docs-report]]", "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]", "[[ISS-0549-design-system-ai-look-badge-callout-sparkles]]", "[[DEC-0352-app-wide-polish-standards]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1211"
---

# ISS-0563: 앱 전체 다듬기 마무리 (남은 로딩 화면, 강조 상자, 배지 아이콘, 문서 정리)

GitHub #1211. 앱 전체 다듬기 3차(#1181~#1201 후속).

## 증상
- 순위, 모의고사 회차 목록·풀이·해설·결과, 문제 상세, 오답 노트 구간, AI 해설 시트가 로딩·오류 전환을 손수 조립.
- `PassqlCallout(icon:)` 3곳(@Deprecated)과 부품 인자 남음. 예상 합격률 화면은 과락 과목 수만큼 강조 상자가 늘어남.
- 깃발·과락 배지 아이콘, 출제 경향 구간 제목 5곳 아이콘 타일.
- 권유형 문구(골라 보세요, 보여 드릴게요, 껐다 켜 보세요)와 결과 연출 밖 느낌표.
- 홈 공지 배너 앞부분이 잘려 보인다는 의심.

## 근본 원인
부품 규칙(1·2차)과 남은 호출부·문서 정리 사이의 잔여분.
