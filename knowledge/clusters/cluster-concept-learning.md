---
type: cluster
topic: concept-learning
created: 2026-10-29
members: 26
status: active
related: []
---

# 클러스터: concept-learning

## 이 주제는
개념 학습·단원

## 현재 상태 요약
(2026-11-30) 개념 본문 블록·안쪽 카드 등장 연출 제거(`PassqlScrollProgress`는 유지) — [[ISS-0565-app-polish-round4-lock-copy-reveal-round-row]]; 개념 단원 끝에도 다음 행동 주 버튼, 개념 문단 머리 간소화 — [[ISS-0552-mock-exam-past-exam-guide-concept-polish]] (공통 기준 [[DEC-0352-app-wide-polish-standards]]). 활성 결정 9개, 열린 이슈 2개. 개념 글 소제목 부제 구분자는 운영 콘텐츠와 레포 원본 모두 `: `로 바뀌었고 앱 해석기는 `: `와 옛 줄표를 모두 읽는다: [[DEC-0277-no-dash-middle-dot-server-cleaner]] (#905), [[DEC-0278-stem-blocks-single-table-shape]] (#903). 레슨 블록 구조는 그대로이고 문단 제목 표기만 바뀌어 [[DEC-0256-concept-lesson-blocks-by-table-header]]를 DEC-0277 이 대체했다. 개념 글은 유형별 레슨 블록(#848, [[DEC-0277-no-dash-middle-dot-server-cleaner]]가 이어받음), 결과가 만들어지는 과정은 움직이는 그림 블록 — [[DEC-0257-concept-animated-diagram-blocks]] (#853). 외울 말은 `**` 형광펜, 개념마다 꼭 외울 것 문단, 표 폭은 빌드에서 검사 — [[DEC-0266-concept-bold-highlight-memorize-section]] (#876, PR #890 머지·이슈 열림). 서술 요약은 아직 작성하지 않았다 — 아래 활성 결정 목록이 현재 기준이다. (2026-11-12) 지문 블록 규칙은 [[DEC-0292-stem-table-match-by-name-short-code-caption]]이 DEC-0278을 이어받음(표 이름 기준·코드 제목 짧은 이름표만, 나머지 그대로).

## 활성 결정
- [[DEC-0292-stem-table-match-by-name-short-code-caption]] — 스키마 표는 이름이 같은 지문 표 자리에만, 코드 제목은 짧은 이름표 주석만 (#1015, DEC-0278 대체)
- [[DEC-0252-concept-reading-single-scroll]] — 개념 읽기는 한 스크롤 카드 구조, 세그먼트 `개념 | 확인 문제`
- [[DEC-0257-concept-animated-diagram-blocks]] — 조인 연결·행 거르기·집합 그림 블록(표 머리글로 구분), 스크롤로 들어오면 진행, 외우는 법 타일 뒤집기
- [[DEC-0218-concept-result-ring-climax]] — 개념 결과: 문제마다 한 칸씩 차는 고리 + 햅틱, 큰 연출은 다 맞힘·단원 끝에만, 단원 숫자 `+1` 뒤 롤링
- [[DEC-0219-keep-one-line-headlines-visualize-instructions]] — 감정·행동 한 줄 제목은 남기고 사용 안내 문장만 시각화
- [[DEC-0221-concept-wrong-rows-expand-in-place]] — 틀린 문제는 시트 대신 목록 줄을 눌러 그 자리에서 펼침
- [[DEC-0222-concept-perfect-fullscreen-scoreboard]] — 다 맞히면 듀오링고식 전체 화면 점수판 (앱 토큰 색, 카드 3장)
- [[DEC-0266-concept-bold-highlight-memorize-section]] — 개념 글 `**` 형광펜, 개념마다 꼭 외울 것(`#memorize`, `| 외울 것 | 답 |`) 문단, 표 폭 빌드 점검 (#876)
- [[DEC-0277-no-dash-middle-dot-server-cleaner]]: 문항과 생성 글에 줄표, 가운뎃점 금지(짝은 용어: 분류, 나열은 쉼표), 프롬프트 맨 앞 규칙 + 서버 ForbiddenPunctuationCleaner, 데이터 표는 스키마 한 곳 (#905)

## 대체된 결정 (역사)
- [[DEC-0278-stem-blocks-single-table-shape]] → DEC-0292
- [[DEC-0253-concept-collapse-only-long-later-sections]] — 긴 문단만 접기 > [[DEC-0256-concept-lesson-blocks-by-table-header]]로 대체
- [[DEC-0217-concept-study-single-segment]] — `핵심 | 자세히 | 문제` 세그먼트 > [[DEC-0252-concept-reading-single-scroll]]로 대체
- [[DEC-0256-concept-lesson-blocks-by-table-header]] → DEC-0277

## 관련 이슈
- [[ISS-0565-app-polish-round4-lock-copy-reveal-round-row]] (resolved, #1222, PR #1227): 개념 첫 화면·토픽·본문 등장 연출 제거, `PassqlScrollReveal` 삭제. 완료 리포트 [[ISS-0565-app-polish-round4-lock-copy-reveal-round-row-report]]
- [[ISS-0552-mock-exam-past-exam-guide-concept-polish]] (resolved, #1184, PR #1195): 무료 모의고사 결과에도 다음 공부 1개, 기출 ↔ 가채점 닫아서 돌아가기, 개념 단원 끝 다음 행동. 완료 리포트 [[ISS-0552-mock-exam-past-exam-guide-concept-polish-report]]
- [[ISS-0533-lock-screen-ox-card-no-credit]] (resolved, #1110): Android 잠금화면 표시 3번에 1번 OX 카드, 크레딧 없음, 비율 설정 화면 없음. 완료 리포트 [[ISS-0531-ox-quiz-expected-pass-lock-screen-ox-report]]
- [[ISS-0531-ox-quiz-leitner-review]] (resolved, #1083): 개념 '바로 확인' 표를 OX 카드로, Leitner 5칸 간격 반복, PR #1118·릴리스 #1119. 완료 리포트(#1086·#1110 공유) [[ISS-0531-ox-quiz-expected-pass-lock-screen-ox-report]]
- [[ISS-0474-question-format-rule-forbidden-punctuation]] (resolved, GitHub #905): 문제 형식 규칙 하네스: 줄표 금지, 표는 스키마 한 곳, SQL 서식, 운영 데이터와 프롬프트 정리
- [[ISS-0472-stem-readability-blocks-single-table]] (resolved, GitHub #903): 문제 지문 가독성: 단락, 목록, 질문 구분, 표 한 가지 모양, SQL 상자
- [[ISS-0465-concept-memorize-highlight-wide-tables]] (open, GitHub #876) — 개념 학습 외울 부분 강조와 과목별 암기 포인트 보강, 가로로 긴 표 정리 (PR #890 머지, 리포트 전)
- [[ISS-0457-concept-animated-diagrams]] (resolved, GitHub #853) — 개념 학습 움직이는 그림(조인 연결·행 거르기·집합)과 뒤집는 암기 타일
- [[ISS-0456-concept-lesson-textbook-blocks]] (resolved, GitHub #848) — 개념 학습 교과서형 요점정리 재설계, 개념 글 63개 다시 쓰기
- [[ISS-0453-app-concept-reading-readability-redesign]] (resolved, GitHub #835) — 개념 학습 화면 가독성 개선과 설명 UX 재설계
- [[ISS-0432-app-concept-tab-redesign]] (resolved, GitHub #764) — 앱 개념 탭 UI/UX 개편
- [[ISS-0358-concept-learning-by-unit]] (open, GitHub #577) — 단원별 개념 학습 (수험서 대체)
- [[ISS-0373-admin-concept-exam-choiceset-tools]] (resolved, GitHub #618) — 관리자 개념 문서·시험 일정·선택지 세트 화면의 미리보기·일괄 처리·필터 부족
