---
type: issue
id: ISS-0575
created: 2026-12-01
topics: [practice, design-system]
symptoms: ["문제 줄이 거의 안 뜸", "남은 지문 30% 조건", "펼친 지문 위에 메모 안 그려짐", "펼친 채 제출하면 지문 남음", "펼친 지문 아래 끝 잘림 더 있음 표시 없음", "다크 경계 약함", "COUNT(*) OVER ()  AS 별칭 다음 줄로 떨어짐", "SQL 정렬 공백 줄바꿈", "AI 보기 SQL 서식 생성마다 다름", question_stem_recall_overlay, PassqlCodeBlock]
root_cause: "「문제」 줄 표시가 남은 지문 30% 기준이라 묻는 문장이 사라져도 안 떴고, 메모 층이 스크롤 본문 안에만 있었으며, 제출 상태를 오버레이가 몰랐고, 넘치는 SQL 줄의 정렬용 연속 공백이 폭을 차지해 엉뚱한 곳에서 꺾였다"
status: resolved
resolution: "[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse-report]]"
related: ["[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse-report]]", "[[DEC-0374-recall-bar-on-question-sentence-hidden-memo-collapse]]", "[[DEC-0375-code-block-overflow-line-alignment-space-collapse]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]", "[[DEC-0364-solving-stem-recall-pinned-bar]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1253"
---

# ISS-0575: 풀이 화면 후속 — 문제 줄 표시 조건, 펼친 지문 메모, 제출 후 접기, SQL 정렬 공백

GitHub #1253. [[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]](#1233)을 iOS 시뮬레이터(운영 서버, 최신 main)로 검수하며 찾은 후속 6건(2026-12-01).

## 증상
1. 표·SQL이 있고 보기가 짧은 일반 문항에서 「문제」 줄이 거의 안 뜸.
2. 펼친 지문(표·SQL) 위에 메모가 안 그려짐.
3. 펼친 채 제출하면 채점 뒤에도 지문이 펼쳐져 결과가 좁게 보임.
4. 펼친 지문 아래 끝이 반쯤 잘려 보이고 「더 있음」 표시 없음, 다크에서 경계 약함.
5. `COUNT(*) OVER ()  AS` 뒤 별칭이 다음 줄에 혼자 떨어짐.
6. AI 보기 SQL 서식이 생성마다 다름(한 줄 그대로 감김 / 절 단위).

## 재현 조건
iPhone 18 Pro 시뮬레이터(iOS 27), 운영 서버. 표·SQL 지문 + 짧은 보기 문항, 펼친 상태 메모·제출.

## 근본 원인
1 남은 지문이 화면 높이 30% 미만일 때만 표시. 2 메모 층이 스크롤 본문 안에만. 3 오버레이에 제출 상태 미전달. 5 넘치는 줄의 정렬 공백. 6 SQL 보기 카드는 원문 그대로 표시.
