---
type: issue
id: ISS-0567
created: 2026-11-30
topics: [design-system, question-bank]
symptoms: ["Z Flip7 들여쓰기 과다", "코드 들여쓰기 오른쪽으로 밀림", "글자 한 자씩 세로 쌓임", "코드 블록 넘침", PassqlCodeBlock, "360dp 글자 1.3배", "보기 번호 두 번 표시", "보기 끝 빈 줄", "CRLF 본문", "문제 오류 신고 미처리 15건"]
root_cause: "PassqlCodeBlock 좁은 폭 줄바꿈(#1035)의 앞 칸(줄 앞 공백 + 짧은 첫 단어) 폭에 상한이 없어, 깊게 들여 쓴 SQL은 좁은 폭·큰 글자에서 앞 칸만으로 한 줄을 거의 다 썼다"
status: resolved
resolution: "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]"
related: ["[[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]", "[[DEC-0360-code-block-hanging-prefix-one-third-cap]]", "[[ISS-0510-daily-set-retry-wrong-and-qa-fixes]]", "[[DEC-0172-flexible-layout-no-fixed-sizes]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1225"
---

# ISS-0567: 좁은 화면에서 문제 본문·코드 들여쓰기 과다, 신고된 문항 내용 오류

GitHub #1225. 사용자 실사용 제보(Galaxy Z Flip7, 2026-11-30).

## 증상
- 들여쓴 SQL이 좁은 화면에서 줄바꿈되며 오른쪽으로 밀려 읽기 어려움. 문제 본문과 보기 카드 모두(같은 부품).
- 360dp·글자 1.3배(Flip7 커버 화면 수준)에서 한 단어씩 줄바꿈, 깊은 들여쓰기에서 세로 쌓임·넘침 경고.
- 본문에 보기가 들어 있고 보기 카드도 따로 보이는 등 어색한 문항 제보.
- 관리자 문제 오류 신고 미처리 15건(2026-04-14 ~ 2026-11-25).

## 재현 조건
폭 약 411dp 이하 또는 큰 글자에서 괄호 위치에 맞춰 22~43칸 들여 쓴 SQL 문항.

## 근본 원인
`app/lib/presentation/design/components/passql_code_block.dart`: [앞 칸 | 나머지] 줄바꿈([[ISS-0510-daily-set-retry-wrong-and-qa-fixes]], #1035)의 앞 칸 폭 상한 없음.
