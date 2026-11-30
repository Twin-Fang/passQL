---
type: issue
id: ISS-0570
created: 2026-11-30
topics: [question-bank, practice]
symptoms: ["보기 표 4개를 그림 한 장에", "보기 카드 이름표만", "① 결과 표", "② 의 표", "그림 크게 보기 깨짐", "그림 왼쪽 위에 작게", "닫기 X 그림 위에 겹침", "그림 선택지형 17건", "보기 번호 어긋남", QuestionFigure]
root_cause: "결과 표 보기 4개를 문제 그림 한 장에 그리고 보기 본문에는 번호 이름표만 넣은 문항 형식(보기 순서를 섞어 카드와 번호도 어긋남), 크게 보기는 Stack의 위치 없는 자식이 닫기 버튼뿐이라 Stack이 버튼 크기로 줄었다"
status: resolved
resolution: "[[ISS-0570-result-table-choices-in-figure-viewer-broken-report]]"
related: ["[[ISS-0570-result-table-choices-in-figure-viewer-broken-report]]", "[[DEC-0368-result-table-choices-json-rows-not-figure]]", "[[DEC-0338-app-figure-white-paper-tap-to-zoom]]", "[[ISS-0540-past-exam-figure-erd-generator]]", "[[ISS-0571-question-data-audit-registration-checks]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1234"
---

# ISS-0570: 결과 표 보기를 그림에 몰아 넣고 보기 카드는 이름표만, 그림 크게 보기 깨짐

GitHub #1234. 사용자 실사용 제보(2026-11-30, Android 약 411dp).

## 증상
- 일부 결과 표 문항이 보기 표 4개를 문제 그림 한 장에 넣고, 보기 카드는 「① 결과 표」 같은 이름표만. 그림과 카드를 오가야 함.
- 같은 형식: 활성 그림 선택지형 17건(결과 표 그림 15, 관계선 그림 2), 2026-11-30 전수 점검.
- 「눌러서 크게 보기」: 그림이 화면에 맞게 안 커지고 흰 화면 왼쪽 위에 작게, 닫기 X가 그림 위에 겹침.

## 재현 조건
오늘의 세트 그룹함수/집계 「위 SQL 의 실행 결과로 옳은 것은?」(ROOM_NO, GUESTS 결과 표 ①~④ 그림) 문항.

## 근본 원인
- 데이터: 그림 + 이름표 보기 형식. 서버가 보기 순서를 섞어 카드 A에 「② 의 표」가 나오는 번호 어긋남도 동반.
- 앱 `question_figure.dart`: `CupertinoPageScaffold`의 느슨한 제약 + `Stack`의 위치 없는 자식이 닫기 버튼뿐 > `Stack`이 버튼 크기로 줄어 그림이 그 안 왼쪽 위에 그려짐.
