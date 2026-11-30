---
type: issue
id: ISS-0571
created: 2026-11-30
topics: [question-bank, admin, ai]
symptoms: ["SQL 보기 끝 빈 줄", "CRLF 섞임", "보기 앞 번호 중복", "① 결과 표 이름표만 보기", "(수정: …) 작성 중간 글", "지문은 그림을 가리키는데 그림 없음", "정답 키 오류 CROSS JOIN", "결과 행 순서 미정 ORDER BY 없음", "화면에 없는 데이터를 전제한 해설", "미리보기 표에 나중에 넣을 행", "TO_DATE 원문 그대로 표시", "AI 개념 보기 정답 검증 없음"]
root_cause: "문항이 들어오는 다섯 경로(단건 등록, 가져오기, AI 문항 생성, AI 실행형 보기, AI 개념 보기) 모두 보기 내용 기계 검사와 저장 전 글 정리가 없었고, AI 개념 보기는 AI가 표시한 정답을 그대로 믿었다"
status: resolved
resolution: "[[ISS-0571-question-data-audit-registration-checks-report]]"
related: ["[[ISS-0571-question-data-audit-registration-checks-report]]", "[[DEC-0369-concept-questions-curated-only-enforced]]", "[[DEC-0370-save-time-text-line-normalization]]", "[[DEC-0371-preview-excludes-trailing-stem-dml]]", "[[DEC-0372-ai-choice-content-rule-regenerate-not-save]]", "[[DEC-0368-result-table-choices-json-rows-not-figure]]", "[[ISS-0567-narrow-code-block-indent-reported-question-cleanup]]", "[[ISS-0570-result-table-choices-in-figure-viewer-broken]]", "[[DEC-0228-concept-ai-only-rewritten-as-curated]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1236"
---

# ISS-0571: 문항 데이터 형식·내용 문제가 계속 나옴 — 전수 점검과 생성·등록 검수 경로 보강

GitHub #1236. 사용자 요청(2026-11-30). #1225·#1234에서 고친 유형이 왜 등록·생성 단계에서 안 걸렸는지 밝히고 활성 1,545문항을 다시 점검.

## 증상
- 보기 표를 그림에 몰고 카드는 이름표만(#1234), 보기 앞 번호 중복·SQL 보기 끝 빈 줄·CRLF(#1225).
- 정답 키 오류(CROSS JOIN, 이미 비활성), 화면에 없는 데이터를 전제한 해설, AI 일회성 보기의 틀린 해설·생성 중간 글.
- 실행 순서형 문항 미리보기 표가 지문 DML로 나중에 넣을 행을 처음부터 보여 줌(3문항), `TO_DATE`·`TO_TIMESTAMP` 입력식이 원문 그대로.

## 재현 조건
관리자 등록·가져오기·편집, AI 보기 생성 경로로 들어온 문항.

## 근본 원인
경로별 검사 부재(리포트 표): 저장 전 글 정리 0/5, 보기 내용 검사는 가져오기의 줄표·SQL 서식뿐, AI 개념 보기는 정답 검증 없음([[DEC-0228-concept-ai-only-rewritten-as-curated]]에 미결로 기록).
