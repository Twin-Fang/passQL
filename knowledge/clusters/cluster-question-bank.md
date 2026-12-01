---
type: cluster
topic: question-bank
created: 2026-10-29
members: 119
status: active
related: []
---

# 클러스터: question-bank

## 이 주제는
문제 등록·품질·검증·신고·토픽·난이도

## 현재 상태 요약
(2026-12-01) 기존 AI 개념 보기 경로는 유지하되 정답 교차 검증 뒤 저장 — [[DEC-0373-concept-ai-choice-independent-second-solve]]; 문항 글 정리는 엔티티 저장 훅 한 곳 — [[DEC-0370-save-time-text-line-normalization]]; 형식 규칙 8(이름표만 결과 표 보기, 앞 번호 중복, 작성 중간 글); 개념 문제는 고정 보기로만 등록 — [[DEC-0369-concept-questions-curated-only-enforced]]; 결과 표 보기는 결과 행 JSON — [[DEC-0368-result-table-choices-json-rows-not-figure]]; 활성 1,545문항 전수 점검 861건 수정, 정답 키 오류 0 — [[ISS-0571-question-data-audit-registration-checks]]; 문제 오류 신고 15건 관리자 API로 처리(신고자 알림, 정답 표시 오류 1건 오답 보정), 미처리 0건; 보기 번호 이중 표시·보기 끝 빈 줄·CRLF 문항 3개 정리, 본문-보기 중복 유형은 전수 0건 — [[ISS-0567-narrow-code-block-indent-reported-question-cleanup]]; (2026-11-07, 자동 생성) 활성 결정 23개, 열린 이슈 1개. 문항 형식 규칙 단일 원본 `QuestionFormatRule`(사유별 결과, 규칙 7개)을 가져오기, 관리자 저장과 편집, 모의고사 공개 검사가 거치고, 문항과 생성 글에는 줄표와 가운뎃점을 쓰지 않으며 데이터 표는 스키마 표 한 곳: [[DEC-0277-no-dash-middle-dot-server-cleaner]] (#905, 운영 데이터와 프롬프트 정리 완료, 코드 배포 전). 지문 화면 규칙: [[DEC-0278-stem-blocks-single-table-shape]] (#903). 운영 문항의 지문 표 자동 정리는 옛 앱 보호를 위해 #903 앱 보급과 최소 버전 상향 뒤 적용: [[DEC-0279-stem-table-data-cleanup-after-min-version]] (#923 열림). 실제 SQLD 형식(결과 행 수, 오류 나는 SQL)과 함정 문제 92개 추가: [[ISS-0479-sqld-real-format-trap-questions]] (#834). 서술 요약은 아직 작성하지 않았다 — 아래 활성 결정 목록이 현재 기준이다. (2026-11-12) 운영 활성 499건 구조 전수조사: 데이터 누락 0, 표 소실 17건은 앱 배치 원인 — [[ISS-0504-question-structure-audit-harness]]. 표 대체는 이름 기준(서버 `QuestionFormatRule`·하네스 lint 포함) — [[DEC-0292-stem-table-match-by-name-short-code-caption]](DEC-0278 대체). (2026-11-16) 문제 그림 필드 `figureSvg` 와 생성기 `tools/question-figure` 로 ERD 그림 문항 46개 운영 반영, 그림은 AI 이미지가 아니라 코드로 — [[DEC-0337-question-figure-code-generator-not-ai-image]] (#1132). 단답형은 만들지 않음 — [[DEC-0340-no-short-answer-convert-to-four-choice]].

## 활성 결정
- [[DEC-0373-concept-ai-choice-independent-second-solve]] — AI 개념 보기 경로 유지, 생성 직후 정답 표시·근거 숨긴 별도 AI 풀이로 정답 키 일치 시에만 저장, 불일치는 3회 한도 재생성 (#1251, 사용자 결정 "유지하고 검증만 추가")
- [[DEC-0372-ai-choice-content-rule-regenerate-not-save]] — AI 보기 세트가 내용 검사(빈 본문·중복·규칙 8)에 걸리면 저장 안 하고 재생성 (#1236)
- [[DEC-0371-preview-excludes-trailing-stem-dml]] — 데이터 미리보기 표는 샘플 끝 지문 DML 구간 제외(샘플 전체가 같으면 제외 안 함), 실행 데이터 불변 (#1236)
- [[DEC-0370-save-time-text-line-normalization]] — 문항 글 정리(CRLF > LF, 앞 빈 줄·끝 공백)는 엔티티 저장 훅 `TextLineNormalizer` 한 곳 (#1236)
- [[DEC-0369-concept-questions-curated-only-enforced]] — 개념 문제는 `CURATED_ONLY`로만 등록(단건·가져오기·편집 전환 차단), 기존 AI 개념 보기 데이터·출제는 그대로 (#1236, DEC-0228 미결 해소)
- [[DEC-0368-result-table-choices-json-rows-not-figure]] — 결과 표 보기는 보기 본문 결과 행 JSON(카드 안 표), 그림 + 이름표 보기 형식 금지(규칙 8) (#1234)
- [[DEC-0337-question-figure-code-generator-not-ai-image]] — 문제 그림은 AI 이미지가 아니라 생성기 `tools/question-figure`(머메이드 또는 명세 > SVG), 지문이 그림을 가리키거나 기호를 읽어야 풀리는 문항에만. DEC-0328 「관계를 지문에 글로」와의 관계는 사용자 확인 필요 (#1132)
- [[DEC-0339-figure-style-close-to-exam-sheet]] — 그림 모양은 시험지와 어느 정도 비슷하게: 이름 상자 밖 한글, 채움 없음, 의존 엔터티 둥근 모서리, `(FK)` 붙여 쓰기, 라벨 상자 없음, 바커 `□` (#1132)
- [[DEC-0340-no-short-answer-convert-to-four-choice]] — 단답형 유형은 만들지 않고 기출 단답형 60문항은 같은 개념 4지선다로 (2024 개정 뒤 단답형 없음, #1085 취소)
- [[DEC-0328-past-exam-rewrite-operation-rules]] — 기출 복원 문항: 지문·보기·정답만 수집, 다시 쓰기 + 5-gram 유사도 0.35 이하 + Oracle 검증, 원본 레포 밖, 가장 최근 1회차 무료, 게시 중단 시 round 태그로 비활성화 (#1079)
- [[DEC-0326-site-past-exam-five-question-preview]] — 소개 사이트는 기출 복원 회차마다 다시 쓴 문항 5개만 지문·보기·정답 공개, 해설·나머지 45문항은 앱. 숨긴 글씨·키워드 나열 금지·공개 정보 페이지·리뷰 규칙은 DEC-0295 에서 이어받음 (#1088, DEC-0295 대체)
- [[DEC-0324-question-internal-tag-namespace-format]] — 문제 내부 관리 태그는 별도 테이블 소문자 `네임스페이스:값`(source·round·trend·batch·concept + 자유 태그), 규칙은 `QuestionInternalTagRule` 한 곳 (#1117)
- [[DEC-0325-import-without-internal-tags-keeps-existing]] — 가져오기에 `internalTags` 칸이 없으면 갱신 시 기존 태그 유지, `[]`일 때만 전부 제거 (#1117)
- [[DEC-0292-stem-table-match-by-name-short-code-caption]] — 스키마 표는 이름이 같은 지문 표 자리에만, 코드 제목은 짧은 이름표 주석만 (#1015, DEC-0278 대체)
- [[DEC-0038-question-json-roundtrip-format]] — 문제 JSON 내보내기·가져오기는 `questionUuid` 유무로 신규/업데이트를 가르고, 토픽은 `topicUuid` 대신 `topicCode`로 쓴다
- [[DEC-0046-oracle-sql-translate-or-concept-only]] — Oracle SQL은 안전한 1:1 치환(`NVL`, `SYSDATE`)만 자동 변환하고, 남는 Oracle 전용 문법은 `CONCEPT_ONLY`로 전환한다
- [[DEC-0049-ai-only-redefined-sql-equivalence]] — `AI_ONLY` 정책은 "주어진 SQL과 동일한 실행 결과를 내는 SQL 고르기"로 재정의한다
- [[DEC-0056-stem-sql-code-block-rule]] — SQL이 들어간 문제 stem은 ```sql 코드 블록으로 쓴다 — 새 문제 생성 규칙이며 기존 예시는 수동으로 바꾼다
- [[DEC-0067-short-meaningful-table-names]] — 문제 스키마 테이블 이름은 시험 회차·번호 대신 짧고 의미 있는 이름으로
- [[DEC-0075-stem-pattern-choice-set-policy-mapping]] — stem 패턴별 `choiceSetPolicy` 매핑 (`AI_ONLY` / `RESULT_MATCH` / `ODD_ONE_OUT`)
- [[DEC-0076-markdown-rules-for-generated-content]] — 문제 콘텐츠(stem·hint·rationale)는 마크다운 활용 규칙을 따른다
- [[DEC-0127-question-delete-as-deactivation]] — 관리자 문제 삭제(단건·일괄)는 `isActive` 비활성화로 하고 영구 삭제는 없앤다
- [[DEC-0141-curated-only-oracle-verified-choices]] — Oracle 전용 문법 문제는 로컬 Oracle에서 검증한 고정 보기(`CURATED_ONLY`)를 실전·연습 모두 그대로 출제한다
- [[DEC-0142-encrypt-sqld-research-materials]] — 출제 경향 조사 원문은 로컬에만 두고 레포에는 AES-256 암호본만 커밋한다
- [[DEC-0158-new-questions-concept-only-curated]] — 2026 경향 신규 문제는 `CONCEPT_ONLY` + `CURATED_ONLY`(고정 보기)로 등록한다
- [[DEC-0159-ai-explanation-grounded-on-execution]] — AI 해설은 실행형 SQL 보기를 샌드박스에서 실행한 실측 결과를 근거로 쓴다
- [[DEC-0163-harness-oracle-xe-21c]] — 문제 검증 도구의 Oracle은 XE 21c로 고정하고, 23ai 전용 문법은 warning으로 점검한다
- [[DEC-0165-numeric-choices-ascending]] — 보기가 모두 숫자면 섞지 않고 오름차순으로 보여 준다
- [[DEC-0193-choice-set-prompts-benchmarked-adoption]] — 선택지 생성 프롬프트는 운영 문제 x Haiku·Gemini 비교 결과로 채택 — 결과가 다른 것은 #699 v2 유지, `max_tokens` 4096, Gemini 온도 유지
- [[DEC-0197-provide-answer-sql-result-in-prompt]] — 일반 SQL(AI_ONLY) 선택지 생성은 기준 SQL을 샌드박스로 실행한 결과를 프롬프트에 주고, 재시도에는 보기별 실제 실행 결과와 "기준과 같음/다름"을 준다
- [[DEC-0225-oracle-conversion-single-converter]] — Oracle 변환·감지는 `OracleSqlCompatibilityConverter` 한 곳에서, 컨트롤러는 서비스 호출만 (호출부별 차이 보존)
- [[DEC-0226-vector-prune-after-deactivation-commit]] — 문제 비활성화 후 벡터 정리는 `QuestionsDeactivatedEvent` 커밋 후 리스너에서 1회, 실패는 로그만
- [[DEC-0228-concept-ai-only-rewritten-as-curated]] — `AI_ONLY` 개념 문제 49개는 비활성화하고 상황·결과형 고정 보기(`CURATED_ONLY`) 문제로 재작성 (오답은 실제 오개념, 결과형은 Oracle 21c 검증)
- [[DEC-0249-result-table-choices-from-executed-sql]] — 결과 표 문제 보기는 AI가 쓴 보기 SQL의 실제 실행 결과로만 (오답 표를 지어내지 않음)
- [[DEC-0277-no-dash-middle-dot-server-cleaner]]: 문항과 생성 글에 줄표, 가운뎃점 금지(짝은 용어: 분류, 나열은 쉼표), 프롬프트 맨 앞 규칙 + 서버 ForbiddenPunctuationCleaner, 데이터 표는 스키마 한 곳 (#905)
- [[DEC-0279-stem-table-data-cleanup-after-min-version]]: 운영 지문 표 자동 정리는 #903 앱이 두 스토어에 나오고 최소 지원 버전을 올린 뒤 적용, 그 전까지 데이터 그대로 (#905, #923)
- [[DEC-0350-past-exam-real-exam-level-standard]] — 기출 복원은 실제 시험 수준: SQL 보통 5~12줄, 표 최대 7행 보통, 함정 1·2개 반반, NULL 30~40%, 모두 고르기 진술 3개 1~3개, 하나만 다른 것 4+, 길이 꾸미지 않기 (#1155)
- [[DEC-0351-choice-order-fixed-and-round-choice-set-repoint]] — ①~④·(가)·ㄱ 로 시작하는 보기는 섞지 않음, 보기 세트 교체 시 회차 문항 같은 트랜잭션 재연결 (#1155)

## 대체된 결정 (역사)
- [[DEC-0278-stem-blocks-single-table-shape]] → DEC-0292
- [[DEC-0050-result-match-text-choices]] → DEC-0249
- [[DEC-0028-realtime-choice-set-with-prefetch]] → DEC-0087
- [[DEC-0030-answer-sql-sandbox-ground-truth]] → DEC-0055
- [[DEC-0037-question-hard-delete-cascade]] → DEC-0127
- [[DEC-0044-bulk-delete-per-item-transaction]] → null

## 핵심 문서
- [[DOC-0007-question-bank-implementation-code-trace]] (internal, 2026-11-13 코드 기준) — 문제 은행 지도: 등록 3경로와 형식 관문, 선택지 세트 관리, 비활성화 삭제, 신고 처리(비활성화·소급 보정·신고자 알림)

## 관련 이슈
- [[ISS-0574-concept-ai-choice-answer-cross-verification]] (resolved, #1251, PR #1252): AI 개념 보기 정답 교차 검증 추가, 운영 대상 문항 0개라 현재 안전망. 완료 리포트 [[ISS-0574-concept-ai-choice-answer-cross-verification-report]]
- [[ISS-0571-question-data-audit-registration-checks]] (resolved, #1236, PR #1242·#1243): 경로별 검사 부재 > 저장 시 정리·규칙 8·개념 고정 보기만·미리보기 DML 제외, 1,545문항 전수 점검 861건 수정(정답 키 0). 338cad52 Oracle 실측·AI 개념 보기 경로 결정 남음. 완료 리포트 [[ISS-0571-question-data-audit-registration-checks-report]]
- [[ISS-0570-result-table-choices-in-figure-viewer-broken]] (resolved, #1234, PR #1235): 결과 표 그림 + 이름표 보기 13문항 > 결과 행 JSON, 그림 크게 보기 `SizedBox.expand`. 완료 리포트 [[ISS-0570-result-table-choices-in-figure-viewer-broken-report]]
- [[ISS-0567-narrow-code-block-indent-reported-question-cleanup]] (resolved, #1225): 신고 15건 처리(해결 5·기각 10), 문항 31cb0b65·381f724c·8f5ee36b 데이터 정리. AI 일회성 보기 품질과 f16c23ee·1e0d1c2e는 남음. 완료 리포트 [[ISS-0567-narrow-code-block-indent-reported-question-cleanup-report]]
- [[ISS-0540-past-exam-figure-erd-generator]] (resolved, #1132): 기출 복원 그림 문항에 그림 없음 > 문제 그림 필드 `figureSvg`·시험지 모양 ERD 생성기·그림 문항 46개 운영 반영, 지문 8문항 수정, 관리자 편집 CRLF > LF, PR #1134·#1139. 완료 리포트 [[ISS-0540-past-exam-figure-erd-generator-report]]
- [[ISS-0535-past-exam-restored-rounds]] (open, #1079): 기출 복원 회차 — 52~62회 11회차 550문항(다시 쓴 문항) 공개, PR #1124·릴리스 #1125. 남은 일 45~51회·학습 모드(#1084)·단답형(#1085)·그림 머메이드 — 단답형은 4지선다 변환으로 취소(DEC-0340), 그림은 생성기 SVG 로 반영(ISS-0540)
- [[ISS-0534-intro-site-past-exam-preview-study-guides]] (resolved, #1088): 소개 사이트 `sqld/past/` 회차마다 5문항 공개·공부 글 3편·가채점 강조 시험일 + 7일. 완료 리포트 [[ISS-0534-intro-site-past-exam-preview-study-guides-report]]
- [[ISS-0526-question-internal-tags]] (resolved, #1117): 문제 내부 관리 태그, PR #1120, 릴리스 #1121 서버만 배포, 운영 213건 백필. 완료 리포트 [[ISS-0526-question-internal-tags-report]]
- [[ISS-0527-sqld-round63-batch07-internal-tags]] (resolved, #1122): 63회 신유형 batch07 37건 태그 포함 등록(1건 verify 실패 미등록), 537 > 574. 완료 리포트 [[ISS-0527-sqld-round63-batch07-internal-tags-report]]
- [[ISS-0519-sqld-round63-trend-new-questions]] (resolved, #1074): 63회 출제 경향 반영(제58~63회), 신규 38건 등록 499 > 537, 서버 형식 규칙 위반 24건 재등록, 기존 5문항 최신 경향 해제, 2026-11-15 릴리스 PR #1094 배포. 완료 리포트 [[ISS-0519-sqld-round63-trend-new-questions-report]]. 교훈 [[LSN-0002-harness-lint-misses-server-format-rule]], [[LSN-0003-question-export-500-limit-backup-by-topic]]
- [[ISS-0502-stem-table-same-columns-overwritten]] (resolved, #1015): 이름 다른 같은 컬럼 표가 지문 표를 덮음, 제약 주석이 코드 제목으로
- [[ISS-0504-question-structure-audit-harness]] (resolved, #1017): 운영 활성 499건 구조 전수조사(데이터 누락 0, 표 소실 17건은 앱 배치), 하네스 lint 3개
- [[ISS-0480-stem-table-sql-format-data-cleanup-deferred]] (open, GitHub #923): 지문 중복 표와 SQL 서식 운영 데이터 정리, #903 앱 보급과 최소 버전 상향 뒤 적용
- [[ISS-0479-sqld-real-format-trap-questions]] (resolved, GitHub #834): 실제 SQLD 출제 형식(결과 행 수, 오류 나는 SQL) 과 함정 문제 92개 등록, 결과 표 해설 지시문 교체, 개념형 AI 세트 8개 내림
- [[ISS-0474-question-format-rule-forbidden-punctuation]] (resolved, GitHub #905): 문제 형식 규칙 하네스: 줄표 금지, 표는 스키마 한 곳, SQL 서식, 운영 데이터와 프롬프트 정리
- [[ISS-0472-stem-readability-blocks-single-table]] (resolved, GitHub #903): 문제 지문 가독성: 단락, 목록, 질문 구분, 표 한 가지 모양, SQL 상자
- [[ISS-0451-result-table-choices-fabricated-unvalidated-sets]] (resolved, GitHub #828) — 결과 표 오답을 AI가 지어냄, 미검증 세트 저장, 직접 실행해보기에 결과 JSON
- [[ISS-0029-realtime-ai-choice-set-prefetch]] (resolved, GitHub #39) — 실시간 AI 선택지 세트 생성 및 프리페치 아키텍처
- [[ISS-0032-admin-direct-question-register]] (resolved, GitHub #46) — 관리자 퀴즈 문제 직접 등록
- [[ISS-0034-register-form-json-import-guide]] (resolved, GitHub #49) — 문제 직접 등록 폼 JSON 불러오기와 등록 가이드
- [[ISS-0038-admin-question-delete-json-loader]] (resolved, GitHub #58) — 관리자 문제 삭제와 수정 폼 JSON 불러오기 기능 누락
- [[ISS-0039-bulk-question-json-import-export]] (resolved, GitHub #60) — 질문 관리에 대량 JSON 내보내기·가져오기와 Sandbox 일괄 검증이 없음
- [[ISS-0041-question-topic-grid-api]] (resolved, GitHub #68) — 문제 탭 카테고리 선택이 Topic API 대신 Mock 코드를 써서 BE와 불일치
- [[ISS-0048-execution-mode-choice-policy-mismatch]] (resolved, GitHub #88) — `executionMode`·`choiceSetPolicy` 분기 누락으로 인한 4가지 버그
- [[ISS-0049-question-register-guide-ai-prompt]] (resolved, GitHub #89) — 문제 등록 가이드라인과 AI 변환 프롬프트가 부실해 생성 JSON 품질이 들쭉날쭉
- [[ISS-0053-admin-question-bulk-delete]] (resolved, GitHub #96) — 관리자 문제 관리에 선택 일괄삭제가 없고 툴바가 과밀
- [[ISS-0056-oracle-dialect-bulk-import-sandbox-fail]] (resolved, GitHub #100) — SQLD 기출 벌크 임포트가 Oracle 방언과 Sandbox URL 파싱 버그로 대량 FAIL
- [[ISS-0061-schema-display-required-guide]] (resolved, GitHub #107) — 문제 풀이 화면 스키마 미표시와 가이드라인 `schemaDisplay` 필수화
- [[ISS-0062-ai-only-choices-mismatch-question-type]] (resolved, GitHub #108) — `AI_ONLY` 문제의 선택지가 SQL이라 "실행 결과로 올바른 것은?" 지문과 맞지 않음
- [[ISS-0063-result-match-policy]] (resolved, GitHub #110) — "실행 결과로 올바른 것은?" 유형을 위한 `RESULT_MATCH` 정책 부재
- [[ISS-0080-stem-markdown-schema-toggle]] (resolved, GitHub #140) — 문제 지문 마크다운 렌더링 및 스키마 접기/펼치기
- [[ISS-0093-admin-topic-edit-button-noop]] (resolved, GitHub #168) — 관리자 토픽 편집 버튼 클릭 시 동작 없음
- [[ISS-0094-topic-category-card-ui]] (resolved, GitHub #169) — AI문제 풀기 카테고리 카드 UI 개선
- [[ISS-0108-admin-guide-table-naming-rule]] (resolved, GitHub #193) — 문제 등록 가이드에 테이블 이름 작성 규칙 추가
- [[ISS-0121-question-report-feature]] (resolved, GitHub #222) — 문제 신고 기능 (신고 API, 관리자 관리 화면)
- [[ISS-0125-question-report-api-quality-fixes]] (resolved, GitHub #227) — 문제 신고 API 코드 품질 버그
- [[ISS-0128-report-button-in-feedback-bar]] (resolved, GitHub #234) — 제출 직후 피드백 바에서 문제를 신고할 수 없음
- [[ISS-0132-result-match-registered-as-ai-only]] (resolved, GitHub #242) — "실행 결과로 올바른 것은?" 문제가 `AI_ONLY`로 등록돼 선택지가 SQL 쿼리로 생성됨
- [[ISS-0133-markdown-guide-for-ai-content]] (resolved, GitHub #243) — AI 생성 콘텐츠가 마크다운을 쓰지 않아 가독성이 떨어짐
- [[ISS-0138-admin-report-resolve-uuid-optional]] (resolved, GitHub #254) — 관리자 신고 처리(resolve)가 UUID 없으면 막힘
- [[ISS-0157-star-rating-shows-three-stars]] (resolved, GitHub #292) — `StarRating` 컴포넌트가 난이도 5점 만점을 별 3개로만 표시
- [[ISS-0176-app-question-flagging-feature]] (resolved, GitHub #331) — 앱 문제 신고 기능
- [[ISS-0208-concept-choice-prompt-v2-quality]] (resolved, GitHub #363) — 개념 문제 AI 선택지 품질 개선 — 정확하고 변별력 있게
- [[ISS-0244-qdrant-orphan-vectors-index-mismatch]] (resolved, GitHub #412) — 임베딩 색인 불일치 — Qdrant 237 vs 활성 문제 192, 미색인 2
- [[ISS-0277-admin-bulk-delete-partial-hard-delete]] (resolved, GitHub #471) — 관리자 문제 일괄 삭제가 부분 실패하고 회원 기록까지 영구 삭제
- [[ISS-0305-sqld-mock-exam-50q-90min]] (resolved, GitHub #500) — SQLD 실전 모의고사 (50문항 90분, 과목별 과락)
- [[ISS-0307-app-quality-roadmap]] (resolved, GitHub #502) — 앱 품질 고도화 로드맵 (모션, AI 해설, 성능, 크레딧, 광고, 모의고사)
- [[ISS-0309-topic-system-hard-question-bank]] (resolved, GitHub #504) — 주제 체계 보강과 실전 난이도 문제 은행 확장
- [[ISS-0313-sqld-2026-trend-curated-choices]] (resolved, GitHub #511) — SQLD 2026 출제 경향 반영 — 문제 풀 정리, 보기 고정, 수집 자료 암호화
- [[ISS-0321-latest-trend-notice-badge]] (resolved, GitHub #523) — 2026 출제 경향 반영 업데이트 공지와 최신 경향 표시
- [[ISS-0322-question-harness-restructure]] (resolved, GitHub #524) — 문제 생성 하네스 구조 개편
- [[ISS-0336-sqld-2026-trend-question-pool-refresh]] (resolved, GitHub #548) — SQLD 2026 출제 경향 재수집, 신규 문제 양산, 기존 문제 풀 보강
- [[ISS-0341-app-difficulty-three-level-display]] (resolved, GitHub #553) — 앱 난이도 표시가 3단계 기준이라 4, 5 문제가 4 / 3으로 표시
- [[ISS-0343-daily-set-question-quality-audit]] (resolved, GitHub #555) — 오늘의 세트 문제 품질 점검 — 동일 보기, 해설 오류, 보기 순서
- [[ISS-0346-harness-env-setup-oracle-21c]] (resolved, GitHub #559) — 문제 검증 도구 환경 준비 자동화, Oracle 버전 호환 점검
- [[ISS-0350-public-question-full-audit]] (resolved, GitHub #565) — 공개 문제 전수 점검 — 보기 중복, 바로 지워지는 오답, 숫자 보기 순서
- [[ISS-0366-admin-question-quality-metrics]] (resolved, GitHub #611) — 관리자 문제 목록·상세에 정답률·풀이 수·신고 수가 없고 정렬이 최신순 고정
- [[ISS-0367-admin-question-bulk-actions-csv]] (resolved, GitHub #612) — 관리자 문제 일괄 처리(활성화·토픽·난이도)와 CSV 내보내기가 없음
- [[ISS-0368-admin-report-bulk-api-filters]] (resolved, GitHub #613) — 신고 처리 서버 일괄 API가 없고 사유 집계가 하드코딩·필터 없음
- [[ISS-0369-admin-topic-subtopic-management-incomplete]] (resolved, GitHub #614) — 관리자 토픽·서브토픽 관리 미완성 — 서브토픽 수정 버튼이 동작하지 않음 (버그)
- [[ISS-0373-admin-concept-exam-choiceset-tools]] (resolved, GitHub #618) — 관리자 개념 문서·시험 일정·선택지 세트 화면의 미리보기·일괄 처리·필터 부족
- [[ISS-0401-hide-question-counts-exam-trend]] (resolved, GitHub #660) — 최신 경향 화면에서 문제 수·표본 크기 숨기기
- [[ISS-0414-odd-one-out-choice-generation-fails]] (resolved, GitHub #704) — '결과가 다른 것' 유형 선택지 생성이 항상 실패
- [[ISS-0416-choice-set-prompts-claude-gemini]] (resolved, GitHub #710) — 선택지 생성 프롬프트 Claude·Gemini 공통 개선
- [[ISS-0419-ai-only-choice-answer-result-feedback]] (resolved, GitHub #720) — 일반 SQL 선택지 생성 — 기준 실행 결과 제공, 재시도 실행 결과 피드백
- [[ISS-0420-questions-tab-trend-section-layout]] (resolved, GitHub #726) — 문제 탭 경향 화면 구간 개편 (앱)
- [[ISS-0435-concept-ai-only-49-rewrite-curated]] (resolved, GitHub #767) — AI 선택지 개념 문제 49개 — 정답 오류와 의미 없는 보기, 고정 보기 문제로 재작성
- [[ISS-0547-past-exam-real-exam-level-rewrite]] (resolved, [[ISS-0547-past-exam-real-exam-level-rewrite-report]]) — 45~63회 950문항 실제 시험 수준 반영, 63회 신규·가채점 마감 (#1155)

## 관련 교훈
- [[LSN-0005-question-export-500-limit-split-before-dedupe]] — 등록 전 중복·건수 집계도 내보내기 500건 상한, 토픽·난이도로 나눠 합계 대조 (#1079)
- [[LSN-0002-harness-lint-misses-server-format-rule]] — 하네스 lint 통과는 서버 형식 규칙 통과가 아님, 가져오기 전 따로 확인 (#1074)
- [[LSN-0003-question-export-500-limit-backup-by-topic]] — 문제 내보내기 1회 500건 한도, 전체 백업은 토픽별로 (#1074)
- [[LSN-0008-import-update-breaks-round-choice-set]] — 문항 갱신 뒤 회차 공개 검사, 그림·표·조합 보기 글은 번호로 시작
