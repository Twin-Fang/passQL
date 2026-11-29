---
type: completion-report
id: ISS-0563
created: 2026-11-29
topics: [design-system]
status: resolved
resolves: "[[ISS-0563-app-polish-final-async-callout-badge-docs]]"
related: ["[[DEC-0352-app-wide-polish-standards]]", "[[ISS-0560-async-switcher-semantic-icons-callout-cleanup]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1211#issuecomment-7256751259"
---

# ISS-0563 완료 리포트: 남은 화면 PassqlAsyncSwitcher 이전, 강조 상자 icon 인자 삭제, 배지 아이콘·문구 정리

GitHub #1211 리포트 댓글 기준. PR #1213, 배포 PR #1215.

## 해결 방법
- 남은 7개 화면 로딩·오류를 `PassqlAsyncSwitcher`로. 사유별 오류 화면(문제 상세)·최소 높이(AI 해설 시트)용 `errorBuilder` 인자 추가.
- 프로필·개념 홈은 슬리버(`CustomScrollView`) 구조라 부품 미적용, 실패 문구만 `loadFailureMessageOf`. 이 예외는 `app/Design.md`에 기록.
- `PassqlCallout` `icon` 인자를 호출부와 부품에서 삭제. 예상 합격률 과락 경고는 상자 1개 안에 과목별 한 줄(화면당 상자 1개, [[DEC-0352-app-wide-polish-standards]]).
- 깃발·과락 배지 아이콘 제거, 오답 노트·모의고사 입구는 `PassqlSemanticIcons`, 목록 행 타일 강조색 한 색, 경향 구간 제목 아이콘 타일 제거.
- 권유형 문구·느낌표를 사실 문장으로. 결과 연출 "모두 맞혔어요!"·"첫 문제 완료!"는 유지.
- `Design.md` 갱신, 쓰지 않는 `exam_trend_pattern_card.dart` 삭제.

## 확인 결과 (버그 아님)
- 홈 공지 배너 잘림: 0·1000ms 캡처는 제목 온전. 2500ms는 흐르기 시작 1초 뒤(초당 30px) 장면.

## 검증
- `flutter analyze` 무이슈, `flutter test` 199개 통과(아키텍처 규칙 테스트 포함). 수정 전후 캡처 9장.
- 테스트 렌더에 Cupertino 아이콘 글꼴이 없어 아이콘은 네모로 보임 — 배치·색만 비교 가능.

## 남은 것
- 잠금화면 완료 문구("화면을 껐다 켜면 잠금화면에 문제가 떠요")가 실제 동작과 맞는지 실기기 확인.
- 아이콘 사전에 같은 뜻 항목이 없는 아이콘(홈 세트 칸 체크·X, 추천·OX 등)은 유지.

## 재발 방지
- 강조 상자는 아이콘 인자 자체가 없어 다시 넣을 수 없음. 슬리버 화면 예외는 Design.md 목록으로만.
