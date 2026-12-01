---
type: decision
id: DEC-0375
created: 2026-12-01
reviewed: null
topics: [design-system, practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse]]", "[[ISS-0575-solving-recall-bar-question-sentence-memo-collapse-report]]", "[[DEC-0367-code-block-continuation-plus-two-proportional-indent]]"]
---

# DEC-0375: 코드 블록에서 넘치는 줄만 정렬용 연속 공백을 한 칸으로 줄이고(따옴표 안 제외), SQL 보기 카드의 한 줄 SQL도 화면에서만 절 단위로 줄을 바꿔 보인다

## 문제 정의 (Context)
정렬용 연속 공백(`COUNT(*) OVER ()  AS`) 때문에 줄이 넘쳐 별칭이 다음 줄에 혼자 떨어졌고, AI 보기 SQL은 생성마다 한 줄 그대로이거나 절 단위라 표시가 들쭉날쭉했다 (GitHub #1253).

## 결정 (Decision)
- `PassqlCodeBlock`: 폭을 넘치는 줄에서만 정렬용 연속 공백을 한 칸으로. 넘치지 않는 줄은 그대로, 따옴표 안 공백은 데이터라 손대지 않음.
- SQL 보기 카드(`choice_item_card.dart`): 한 줄 SQL을 절 단위로 줄바꿈해 표시. 복사·실행 SQL은 원문 그대로.
- [[DEC-0367-code-block-continuation-plus-two-proportional-indent]]의 줄 앞 들여쓰기(+2칸 이어 쓰기, 1/3 비례 축소)는 그대로 — 대체가 아니라 줄 안 공백 처리 추가. DEC-0367 영향 범위의 "절 단위 줄바꿈은 직접 실행해보기 정답 SQL에만"이 SQL 보기 카드까지 넓어짐.

## 검토한 대안 (Alternatives)
- 모든 줄에 공백 축소: 원래 맞춰 둔 정렬이 깨져 넘치는 줄로 한정(리포트 「주의사항」).
- 그 밖의 비교는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- `COUNT(*) OVER () AS N`이 한 줄에 들어감, SQL 보기 표시 일정.

**부정**
- 넘치는 줄은 정렬이 풀려 보임. 그 밖은 논의 기록 없음.

## 영향 범위 (Scope)
`app/lib/presentation/design/components/passql_code_block.dart`(앱 전역 코드 상자), `app/lib/presentation/widgets/question/choice_item_card.dart`. 웹은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1253 리포트 댓글 「핵심 구현」·「주의사항」(PR #1254)
