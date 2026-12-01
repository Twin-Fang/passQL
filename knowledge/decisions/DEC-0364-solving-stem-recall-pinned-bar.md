---
type: decision
id: DEC-0364
created: 2026-11-30
reviewed: null
topics: [practice, design-system]
status: superseded
supersedes: null
superseded_by: DEC-0374
related: ["[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap]]", "[[ISS-0569-solving-stem-recall-memo-pill-tips-code-wrap-report]]"]
---

# DEC-0364: 풀이 화면에서 지문이 화면 밖으로 나가면 상단에 「문제 + 질문 한 줄」 고정 줄을 붙이고, 누르면 그 자리에서 지문을 펼친다(시안 B) — 일반 풀이·챕터 풀이에만, 모의고사 제외

## 문제 정의 (Context)
실행 결과 문제는 지문 표 + SQL + 보기 표 4개라 한 화면에 안 들어가, 보기를 비교하며 지문을 보려면 계속 위아래로 스크롤해야 했다 (GitHub #1233).

## 결정 (Decision)
- 지문이 화면 밖이면 상단에 「문제 + 질문 한 줄」 줄을 고정한다. 누르면 그 자리에서 지문을 펼치고, 보기는 계속 보이고 선택할 수 있다.
- 적용: 일반 풀이 화면, 챕터 풀이. 모의고사는 실제 시험처럼 두려고 넣지 않는다.

## 검토한 대안 (Alternatives)
- A. 바닥 시트, C. 떠 있는 버튼 + 시트: 시트가 보기를 덮어 "지문 보며 고르기" 목적과 맞지 않음.
- 분할 화면: 화면이 무겁고 어느 쪽이 스크롤될지 예측하기 어려움.

## 결과 (Consequences)
**긍정**
- 지문과 보기를 한 시야에서 비교, 펼쳐도 보기를 가리지 않음.

**부정**
- 모의고사에서는 여전히 스크롤로 지문 확인. 그 밖은 논의 기록 없음.

## 영향 범위 (Scope)
`app/lib/presentation/widgets/question/question_stem_recall_overlay.dart`, `question_solving_body.dart`, `widgets/chapter/chapter_question_body.dart`, `pages/questions/chapter_page.dart`. 웹은 리포트에 언급 없음.

## 출처 (References)
- GitHub #1233 리포트 댓글 「시안 비교」·「주의사항」(PR #1241)
