---
type: decision
id: DEC-0368
created: 2026-11-30
reviewed: null
topics: [question-bank]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0570-result-table-choices-in-figure-viewer-broken]]", "[[ISS-0570-result-table-choices-in-figure-viewer-broken-report]]", "[[DEC-0249-result-table-choices-from-executed-sql]]", "[[DEC-0337-question-figure-code-generator-not-ai-image]]", "[[DEC-0338-app-figure-white-paper-tap-to-zoom]]", "[[LSN-0008-import-update-breaks-round-choice-set]]", "[[ISS-0571-question-data-audit-registration-checks]]"]
---

# DEC-0368: 결과 표를 고르는 문항의 보기는 보기 본문에 결과 행 JSON 배열로 넣어 카드 안에 표로 보여 주고, 보기 표를 문제 그림에 몰아 그린 뒤 카드에 이름표만 두는 형식은 쓰지 않는다

## 문제 정의 (Context)
결과 표 문항 일부가 보기 ①~④ 표를 문제 그림 한 장에 그리고 보기 카드에는 「① 결과 표」 이름표만 두어, 그림과 카드를 오가야 했고 서버가 보기 순서를 섞어 카드 A에 「② 의 표」가 나오는 번호 어긋남도 생겼다 (GitHub #1234).

## 결정 (Decision)
- 결과 표 보기는 보기 본문에 결과 행 JSON 배열. 앱 `ChoiceItemCard`(`parseResultRows` > `ResultRowsTable`), 웹 `ChoiceCard`가 같은 기준으로 표를 그려 데이터만 바꾸면 앱·웹 모두 반영.
- 지문은 「실행 결과로 옳은 것은?」, 보기만 그린 그림은 문항에서 제거, 정답 키 불변.
- 운영 전환: 13문항(#1234) + 18문항(#1236). 관계선 그림(`03a1307f`)처럼 표로 못 바꾸는 그림 보기는 유지.
- 재유입 차단: 형식 규칙 8 `CHOICE_LABEL_ONLY`(이름표만 결과 표 보기 거부, #1236 [[ISS-0571-question-data-audit-registration-checks]]).

## 검토한 대안 (Alternatives)
논의 기록 없음(이슈 본문 예상 동작을 그대로 채택).

## 결과 (Consequences)
**긍정**
- 카드 안에서 바로 비교, 보기 순서를 섞어도 번호 어긋남 없음.

**부정**
- 같은 형식 비활성 보기 세트는 옛 형식으로 남아, 다시 켜면 문제가 돌아온다.

## 영향 범위 (Scope)
운영 문항 데이터(보기 본문·지문·그림), `QuestionFormatRule` 규칙 8. 표 렌더링은 기존 결과 표 보기(`kind=TEXT` JSON, [[DEC-0249-result-table-choices-from-executed-sql]])와 같은 경로. [[LSN-0008-import-update-breaks-round-choice-set]]의 "결과 표 보기 글은 번호로 시작" 안내는 결과 표에는 더 해당하지 않음(그림 보기에만 남음).

## 출처 (References)
- GitHub #1234 이슈 본문, 리포트 댓글, 배포 댓글(PR #1235, #1240)
