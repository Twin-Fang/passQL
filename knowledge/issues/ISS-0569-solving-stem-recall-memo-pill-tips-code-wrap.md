---
type: issue
id: ISS-0569
created: 2026-11-30
topics: [practice, design-system]
symptoms: ["보기 보며 문제 다시 보기 어려움", "지문 다시 보려고 위아래 스크롤", "실행 결과 문제 보기 표 4개", "메모 펜 맨 밑에서만 보임", "메모 중이에요 토스트가 보기 가림", "메모 도구 막대 공간 차지", "풀이 기능 안내 없음", "SQL 정렬 들여쓰기 이어 쓰기와 겹침", "줄바꿈 측정 자간 누락 끝 글자 잘림", PassqlCodeBlock, PassqlMemoScope]
root_cause: "풀이 화면이 지문과 보기를 한 시야에 두는 장치 없이 세로 나열이었고, 메모 펜·도구 막대가 하단 고정, 기능 안내 부재, 코드 블록 넘친 줄이 정렬 들여쓰기와 같은 칸에서 이어지고 줄바꿈 측정에 바깥 자간 0.3이 빠져 있었다"
status: resolved
resolution: "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]"
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]", "[[DEC-0364-solving-stem-recall-pinned-bar]]", "[[DEC-0365-memo-pen-top-bar-draggable-pill-toolbar]]", "[[DEC-0366-first-encounter-one-time-feature-tips]]", "[[DEC-0367-code-block-continuation-plus-two-proportional-indent]]", "[[ISS-0473-solving-memo-pen-toggle]]", "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1233"
---

# ISS-0569: 풀이 화면에서 보기를 보며 문제를 다시 보기 어려움, 메모 펜·안내, 문제 SQL 들여쓰기 가독성

GitHub #1233. 사용자 실사용 제보(2026-11-30, Android 약 411dp). 메모·기능 안내는 같은 날 범위 추가 댓글 2건.

## 증상
- 실행 결과 문제(지문 표 + SQL + 보기 표 4개)는 보기를 비교하며 지문을 보려면 계속 위아래 스크롤.
- 메모 연필 버튼은 맨 밑까지 내려야 보이고, 메모 모드 안내 토스트가 보기를 가리며 하단 도구 막대가 공간을 크게 씀.
- 메모 등 풀이 화면 기능을 알려 주는 곳이 없음.
- 정렬용 들여쓰기 SQL(예: `SELECT NAME,` 아래 `MAX(CASE ...)` 7칸)이 좁은 폭에서 이어 쓰기와 겹쳐 읽기 어려움.

## 재현 조건
오늘의 세트 PIVOT 실행 결과 문제에서 보기 A~D를 보며 지문 확인.

## 근본 원인
화면 구조(지문·보기 세로 나열, 펜·도구 막대 하단), 안내 부재. 코드 블록: 넘친 줄이 원래 줄과 같은 칸에서 이어져 다음 절과 구분 안 됨, 줄바꿈 측정에 바깥 텍스트 스타일 자간 0.3 누락(`passql_code_block.dart`).
