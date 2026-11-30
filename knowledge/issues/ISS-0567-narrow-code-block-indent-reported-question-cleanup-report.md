---
type: completion-report
id: ISS-0567
created: 2026-11-30
topics: [design-system, question-bank]
status: resolved
resolves: "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup]]"
related: ["[[DEC-0360-code-block-hanging-prefix-one-third-cap]]", "[[ISS-0510-daily-set-retry-wrong-and-qa-fixes-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1225#issuecomment-7273954029"
---

# ISS-0567 완료 리포트: 코드 블록 앞 칸 폭 1/3 상한, 문항 3개 데이터 정리, 신고 15건 처리

GitHub #1225 리포트 댓글 기준. 화면은 PR #1230, 문항·신고는 운영 데이터.

## 해결 방법
- **화면** `PassqlCodeBlock`: 앞 칸 폭을 한 줄 고정폭 글자 수의 1/3로 제한(실제 폭·글자 배율로 계산) — [[DEC-0360-code-block-hanging-prefix-one-third-cap]]. 줄 앞 공백은 상한에서 자르고, 첫 단어는 상한 안 + 뒤에 본문이 남을 때만 앞 칸에. 코드 글자 크기는 그대로.
- **문항 데이터**(운영 DB, 바꾸기 전 행 백업 후 원문 정확히 일치하는 행만):
  - 31cb0b65: 보기 앞 ①~④ 삭제(카드 번호 A~D와 이중 표시).
  - 381f724c: SQL 보기 끝 줄바꿈 삭제(카드 아래 빈 줄).
  - 8f5ee36b: 본문 CRLF > LF(활성 문항 중 유일).
- **신고 15건**(관리자 API, 신고자 알림 포함): 해결 + 오답 보정 1(ce9c83e5 정답 표시 오류, 이 보기 세트로 푼 기록은 정답으로 보정), 해결 4, 기각 10(정답 키가 맞는 7건은 근거를 사유로, 이미 비활성 3건). 미처리 15 > 0.

## 근본 원인 (확정)
앞 칸 폭 상한 없음(이슈 노트). 제보 유형(본문에 보기 글 + 보기 카드)은 활성 1,545문항 전수 점검에서 0건. 비슷해 보이는 그림 선택지형 17건은 의도된 형식이라 유지.

## 검증
- `flutter analyze` 문제 없음, `flutter test` 199개 통과(최신 main 위 재확인).
- 360·411dp x 글자 1.0·1.3배, 라이트·다크 전후 렌더 비교. 411dp/1.0배는 전과 같은 모양(픽셀 비교).
- 운영 DB: 수정 9행 모두 `UPDATE 1`, 신고 RESOLVED 9·DISMISSED 10(PENDING 0).

## 남은 것
- AI 일회성 보기 세트의 틀린 해설·생성 중간 글·말이 안 되는 오답 반복 > 생성 프롬프트·검수 단계 점검은 별도 작업.
- f16c23ee(지문에 `ORDER BY` 없어 행 순서 미정), 1e0d1c2e(상수 계산인데 `FROM T1`)는 정답 SQL과 샌드박스 스키마를 함께 바꿔야 해 미수정.

## 교훈
코드 줄바꿈은 좁은 폭(360dp)과 큰 글자(1.3배)를 함께 놓고 가장 깊은 들여쓰기 문항으로 확인.
