---
type: decision
id: DEC-0360
created: 2026-11-30
reviewed: null
topics: [design-system]
status: superseded
supersedes: null
superseded_by: DEC-0367
related: ["[[ISS-0567-narrow-code-block-indent-reported-question-cleanup]]", "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]", "[[ISS-0510-daily-set-retry-wrong-and-qa-fixes-report]]", "[[DEC-0172-flexible-layout-no-fixed-sizes]]", "[[DEC-0292-stem-table-match-by-name-short-code-caption]]", "[[DEC-0367-code-block-continuation-plus-two-proportional-indent]]"]
---

# DEC-0360: 코드 블록 줄바꿈의 앞 칸(줄 앞 공백 + 매단 첫 단어) 폭은 한 줄 고정폭 글자 수의 1/3로 제한하고, 코드 글자 크기는 줄이지 않는다

## 문제 정의 (Context)
`PassqlCodeBlock`은 넘친 줄을 원래 줄 앞 공백 + 짧은 첫 단어 뒤에서 이어 쓴다([[ISS-0510-daily-set-retry-wrong-and-qa-fixes-report]], #1035). 이 앞 칸 폭에 상한이 없어, 22~43칸 들여 쓴 SQL은 좁은 폭(360dp)·큰 글자(1.3배)에서 나머지 칸에 글자가 한 자씩 세로로 쌓이거나 넘쳤다 (GitHub #1225, Galaxy Z Flip7 제보).

## 결정 (Decision)
- 앞 칸 폭 상한 = 실제 폭과 글자 배율로 계산한 한 줄 고정폭 글자 수의 1/3. 본문 칸은 항상 2/3 이상.
- 줄 앞 공백은 상한에서 자른다. 첫 단어는 상한 안에 들어가고 뒤에 본문이 남을 때만 앞 칸에 붙인다.
- 코드 글자 크기는 그대로 둔다.
- #1035의 이어 쓰기 방식은 유지하고 상한만 더한다(대체 아님).

## 검토한 대안 (Alternatives)
- 비율을 1/3보다 키우기: 좁은 폭에서 다시 세로 쌓임이 생겨 고르지 않음 (리포트 「판단 근거·주의」).
- 코드 글자 크기 줄이기: 리포트에 "코드 글자 크기는 그대로 두었다"만 있고 비교·탈락 이유는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 좁은 폭·큰 글자에서도 한 줄에 여러 단어, 넘침 없음. 411dp·1.0배는 전과 같은 모양(픽셀 비교).

**부정**
- 상한에 걸린 줄은 이어지는 줄과 시작 위치가 같아 아주 깊은 단계 구분이 일부 흐려짐. 읽기와 넘침을 우선.

## 영향 범위 (Scope)
`app/lib/presentation/design/components/passql_code_block.dart`(앱 전역 코드 상자: 문제 본문, 보기 카드 등). 웹 코드 블록은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1225 이슈 본문, 리포트 댓글(PR #1230)
