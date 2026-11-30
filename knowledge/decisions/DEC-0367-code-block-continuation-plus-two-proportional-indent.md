---
type: decision
id: DEC-0367
created: 2026-11-30
reviewed: null
topics: [design-system]
status: active
supersedes: DEC-0360
superseded_by: null
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]", "[[DEC-0360-code-block-hanging-prefix-one-third-cap]]", "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]", "[[DEC-0172-flexible-layout-no-fixed-sizes]]"]
---

# DEC-0367: 코드 블록 넘친 줄은 그 줄 들여쓰기 + 2칸에서 이어 쓰고, 가장 깊은 줄의 들여쓰기가 한 줄 폭의 1/3을 넘으면 모든 들여쓰기를 같은 비율로 줄인다 — 측정은 렌더 스타일(자간 포함)과 같게

## 문제 정의 (Context)
[[DEC-0360-code-block-hanging-prefix-one-third-cap]](#1225)은 #1035의 [줄 앞 공백 + 매단 첫 단어] 앞 칸을 유지하고 줄 앞 공백을 1/3에서 잘랐다. 그래도 정렬용 들여쓰기 SQL은 이어진 줄이 다음 절과 같은 칸에서 시작해 구분되지 않았고, 상한에서 자르면 `ELSE`·`END`처럼 깊이가 다른 줄이 한 칸으로 겹쳤다. 줄바꿈 측정에 바깥 자간 0.3이 빠져 끝 글자 잘림도 있었다 (GitHub #1233).

## 결정 (Decision)
- 원래 줄은 제 들여쓰기 그대로. 넘친 뒷부분은 그 들여쓰기 + 2칸(`_continuationIndentColumns`). 첫 단어를 매다는 앞 칸 방식(#1035)은 쓰지 않는다.
- 들여쓰기 상한 = 한 줄 고정폭 글자 수의 1/3(`_maximumIndentWidthRatio`, DEC-0360 값 유지). 가장 깊은 줄이 상한을 넘으면 블록 전체를 같은 비율로 축소(자르지 않음) > 줄 사이 깊이 순서 유지.
- 줄바꿈 측정 스타일 = 바깥 기본 글자 스타일을 합친 렌더 스타일.
- 코드 글자 크기는 그대로(DEC-0360 유지).

## 검토한 대안 (Alternatives)
- DEC-0360 방식(상한에서 자르기 + 첫 단어 매달기): 깊이가 다른 줄이 겹치고 이어진 줄이 다음 절과 구분 안 돼 대체(리포트 「핵심 구현」).
- 그 밖의 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 이어진 줄과 다음 절 구분, 깊은 블록도 `ELSE`·`END` 깊이 차이 유지. 폭 360·411, 글자 10·13 라이트·다크 확인.

**부정**
- 1/3과 +2칸은 맞물린 값이라 하나만 바꾸면 깊이가 다시 겹칠 수 있음. 비례 축소된 블록은 실제 칸 수보다 얕게 보임.

## 영향 범위 (Scope)
`app/lib/presentation/design/components/passql_code_block.dart`(앱 전역 코드 상자: 지문, 보기 카드 등). 표시용 절 단위 줄바꿈 `app/lib/core/utils/sql_display_format.dart`는 직접 실행해보기 정답 SQL에만. 웹 코드 블록은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1233 리포트 댓글 「핵심 구현」·「주의사항」(PR #1241), 커밋 5a056cda·4119a784
