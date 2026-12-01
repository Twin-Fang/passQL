---
type: cluster
topic: ai
created: 2026-10-29
members: 134
status: active
related: []
---

# 클러스터: ai

## 이 주제는
AI 서버·LLM 호출·선택지 생성·해설·프롬프트·임베딩

## 현재 상태 요약
(2026-12-01) AI 개념 보기는 생성 직후 별도 AI 풀이로 정답 키 교차 검증, 일치할 때만 저장(운영 대상 0개, 안전망) — [[DEC-0373-concept-ai-choice-independent-second-solve]]; 해설 백필 1회 24세트 — [[ISS-0573-explanation-backfill-sets-per-run-24]]; AI 해설은 비노출 메모 칸 없이 Claude 구조화 출력(strict 스키마, 기본 thinking) — [[DEC-0361-explanation-no-hidden-notes-claude-structured-output]](DEC-0194 대체); Claude 거절·상한·빈 응답은 실패로 Gemini에 넘김 — [[DEC-0362-claude-unusable-response-is-failure-next-connection]]; 실패 세트 20초 뒤 사용자 조회로 재생성 — [[DEC-0363-failed-explanation-user-retry-after-cooldown]]; AI 보기는 내용 검사 실패 시 재생성 — [[DEC-0372-ai-choice-content-rule-regenerate-not-save]]; 다음 문제 보기 미리 생성(`PrefetchService`)은 호출 0건 죽은 코드라 삭제, `ChoiceSetSource.AI_PREFETCH`는 계약·DB 값이라 유지 — [[ISS-0566-dead-quiz-session-prefetch-removed]]; 벡터 검색 5초 제한 + 서킷, 오류 해설 하루 50회 제한 — [[ISS-0555-server-performance-reliability-cost]]. 활성 결정 47개, 열린 이슈 1개. AI 생성 글(보기 근거와 본문, 해설, 통계 분석, 세션 코멘트)은 저장, 응답 전에 서버 `ForbiddenPunctuationCleaner` 하나로 줄표와 가운뎃점을 정리하고, 생성 프롬프트 12개는 맨 앞에 문체 규칙: [[DEC-0277-no-dash-middle-dot-server-cleaner]] (#905). AI 새 보기 칩은 제출 전 지금 문제부터 적용, 같은 화면 생성 겹침 없음, 웹도 회원 방식을 지킴: [[DEC-0275-choice-mode-chip-applies-before-submit]] (#907, #913, DEC-0261 대체). 이상 main 머지, 배포 전. 통계 AI 분석은 서버 판정 + LLM 한 문장 — [[DEC-0259-ai-analysis-server-decides-llm-explains]], 예상 점수 — [[DEC-0260-exam-forecast-score-thresholds]]. 프롬프트 키 원본은 `PromptKey` — [[DEC-0265-prompt-key-enum-single-source]]. LLM 재시도·대체 호출은 `error_kind` 기준 — [[DEC-0267-ai-retry-fallback-by-error-kind]]. AI 코멘트는 없는·남의 세션이면 LLM 없이 고정 응답, 회원별 요청 제한, 재색인은 트랜잭션 밖 — [[ISS-0467-server-audit-llm-limit-osiv-choice-set-cache]]. 서술 요약은 아직 작성하지 않았다 — 아래 활성 결정 목록이 현재 기준이다.

## 활성 결정
- [[DEC-0373-concept-ai-choice-independent-second-solve]] — AI 개념 보기 경로 유지, 생성 직후 정답 표시·근거 숨긴 별도 AI 풀이로 정답 키 일치 시에만 저장, 불일치는 3회 한도 재생성 (#1251, 사용자 결정 "유지하고 검증만 추가")
- [[DEC-0372-ai-choice-content-rule-regenerate-not-save]] — AI 보기 세트가 내용 검사(빈 본문·중복·규칙 8)에 걸리면 저장 안 하고 재생성 (#1236)
- [[DEC-0363-failed-explanation-user-retry-after-cooldown]] — 실패 3회 다 쓴 해설 세트도 실패 20초 뒤 사용자 조회 1회로 재생성(세트당 분당 3회), 백필은 3회 미만만 (#1232)
- [[DEC-0362-claude-unusable-response-is-failure-next-connection]] — Claude 거절·토큰 상한·빈 본문은 HTTP 200이어도 실패 > 다음 연결(Gemini), 해설은 같은 연결 순서 재시도 없음 (#1232)
- [[DEC-0361-explanation-no-hidden-notes-claude-structured-output]] — 해설 스키마에 비노출 메모 칸 없음, Claude는 `output_config.format` + strict 스키마·모델 기본 thinking, 근거 우선순위·저장 전 검증은 DEC-0194 그대로 (#1232, DEC-0194 대체)
- [[DEC-0025-redis-shared-app-settings]] — Spring이 `app_setting`을 Redis(`passql:settings:{key}`)에 쓰고 AI 서버가 읽어 설정을 공유
- [[DEC-0040-choice-response-hides-answer]] — 선택지 생성 응답에는 정답·해설을 넣지 않고, 정답 판정은 제출 시 서버가 `choiceSetId`의 선택지 세트로 한다
- [[DEC-0042-ai-comment-cache-evict-on-submit]] — AI 영역 분석 코멘트는 별도 API로 Redis 24시간 캐싱하고, 제출 시 직접 evict한다
- [[DEC-0049-ai-only-redefined-sql-equivalence]] — `AI_ONLY` 정책은 "주어진 SQL과 동일한 실행 결과를 내는 SQL 고르기"로 재정의한다
- [[DEC-0052-result-match-policy-equivalence-type]] — AI_ONLY EXECUTABLE 문제는 "동일 결과를 내는 SQL 찾기" 유형으로 재정의하고 `RESULT_MATCH` 선택지 정책을 추가
- [[DEC-0074-shared-markdowntext-component]] — AI 텍스트·해설·지문은 공용 `MarkdownText`로 렌더링하고 `useAiText`는 쓰지 않는다
- [[DEC-0076-markdown-rules-for-generated-content]] — 문제 콘텐츠(stem·hint·rationale)는 마크다운 활용 규칙을 따른다
- [[DEC-0077-rag-recommendation-with-random-fallback]] — 문제 추천은 Qdrant 벡터 검색 기반 개인화, 신호 집계는 Java·검색은 Python, 실패 시 RANDOM 폴백
- [[DEC-0083-session-scoped-recommendation-exclusion]] — 추천 새로고침은 이번 세션에서 본 문제만 제외하고, 푼 문제 영구 제외는 하지 않는다
- [[DEC-0086-permit-async-dispatch-in-security]] — Spring Security에서 `DispatcherType.ASYNC`는 인증 재검사 없이 `permitAll()`
- [[DEC-0100-explain-prompt-context-in-server]] — AI 해설 프롬프트에 규칙·샘플 데이터·전체 선택지를 서버(`AiExplainService`)가 넣는다
- [[DEC-0113-similar-via-recommend-reuse]] — 유사 문제는 AI 서버를 새로 만들지 않고 기존 `POST /api/ai/recommend`를 Spring에서 조합해 쓴다
- [[DEC-0122-remove-python-ai-stubs]] — Python AI 서버의 미구현 스텁 3개(`explain_error`·`diff_explain`·`similar`)를 삭제하고 문서를 정정한다
- [[DEC-0125-embedding-model-env-only]] — 임베딩 모델은 관리자 설정(DB)이 아니라 `.env` 단일 원본으로 둔다
- [[DEC-0137-pregenerate-choice-explanations-db]] — 선택지 해설은 세트 저장 직후 별도 호출로 미리 생성해 DB에 영구 저장하고, 샌드박스 미검증 세트는 제외
- [[DEC-0146-structured-explanation-once-per-set]] — AI 해설은 고정 섹션 형식으로 선택지 세트당 한 번 만들어 저장하고, 없으면 "생성 중"을 돌려주며 백그라운드에서 만든다
- [[DEC-0154-close-explanation-sheet-on-next]] — 풀이 중 "다음"으로 넘어가면 해설 시트를 닫는다 (해설함·백그라운드 조회는 유지)
- [[DEC-0155-exam-tip-after-answer-reason]] — AI 해설 화면 순서는 판정 → 정답 근거 → 시험 팁 → 핵심 개념 → 헷갈리는 지점 → 보기별 판단
- [[DEC-0158-new-questions-concept-only-curated]] — 2026 경향 신규 문제는 `CONCEPT_ONLY` + `CURATED_ONLY`(고정 보기)로 등록한다
- [[DEC-0159-ai-explanation-grounded-on-execution]] — AI 해설은 실행형 SQL 보기를 샌드박스에서 실행한 실측 결과를 근거로 쓴다
- [[DEC-0160-ai-call-log-tokens-cost-400-days]] — AI 비용은 `ai_call_log`의 모델·토큰 × 앱 설정 단가표로 추정하고, 호출 기록은 요약 테이블 없이 400일 보관한다
- [[DEC-0162-keep-per-feature-gemini-models]] — 해설·오류 설명·개념 선택지는 `gemini-3.5-flash-lite`, SQL·결과표 선택지·AI 코멘트·문제 생성은 `gemini-2.5-flash-lite` 유지
- [[DEC-0164-ai-server-traefik-blue-green]] — AI 서버도 백엔드와 같은 Traefik blue/green으로 배포하고 drain은 75초
- [[DEC-0187-claude-provider-by-model-prefix]] — AI 제공자는 모델 이름으로 고르고(`claude-*` → Claude), 기본 모델은 가장 싼 `claude-haiku-5-5`, Gemini 경로는 유지
- [[DEC-0188-ai-connections-priority-fallback]] — AI 키는 관리자 "AI 연결" 목록(제공자+키+기본 모델+우선순위)으로 관리하고, 한도·키·서버 오류면 다음 연결로 넘어가며 요청 형식 400은 즉시 실패
- [[DEC-0193-choice-set-prompts-benchmarked-adoption]] — 선택지 생성 프롬프트는 운영 문제 x Haiku·Gemini 비교 결과로 채택 — 결과가 다른 것은 #699 v2 유지, `max_tokens` 4096, Gemini 온도 유지
- [[DEC-0195-targeted-regeneration-without-version-bump]] — 해설 일부만 다시 만들 때는 프롬프트 버전을 올리지 않고 대상 세트만 `explanation_prompt_version`을 낮춰 백필이 재생성하게 한다
- [[DEC-0196-gemini-fallback-3-1-flash-lite]] — 2순위 Gemini 대체 모델은 `gemini-3.1-flash-lite` (1순위 `claude-haiku-5-5` 유지)
- [[DEC-0197-provide-answer-sql-result-in-prompt]] — 일반 SQL(AI_ONLY) 선택지 생성은 기준 SQL을 샌드박스로 실행한 결과를 프롬프트에 주고, 재시도에는 보기별 실제 실행 결과와 "기준과 같음/다름"을 준다
- [[DEC-0226-vector-prune-after-deactivation-commit]] — 문제 비활성화 후 벡터 정리는 `QuestionsDeactivatedEvent` 커밋 후 리스너에서 1회, 실패는 로그만
- [[DEC-0228-concept-ai-only-rewritten-as-curated]] — `AI_ONLY` 개념 문제 49개는 비활성화하고 상황·결과형 고정 보기(`CURATED_ONLY`) 문제로 재작성
- [[DEC-0249-result-table-choices-from-executed-sql]] — 결과 표 문제 보기는 AI가 쓴 보기 SQL의 실제 실행 결과로만 (오답 표를 지어내지 않음)
- [[DEC-0250-never-store-unvalidated-sql-choice-sets]] — SQL·결과 표 보기 세트는 샌드박스 검증 통과만 저장·노출, 전수 검증으로 기존 세트 재채점
- [[DEC-0251-practice-reuse-random-validated-sets]] — 연습 모드는 검증 통과 세트 최신 5개 중 무작위, 실전 모드는 매번 생성
- [[DEC-0258-ai-comment-pro-only-all-forms]] — AI 코멘트는 결과·통계 모두 프로 전용 (#699 무료 하루 1회 폐지, #860)
- [[DEC-0259-ai-analysis-server-decides-llm-explains]] — 통계 AI 분석: 서버가 판정·우선순위·문구, LLM 은 토픽별 헷갈리는 개념 한 문장 (#861)
- [[DEC-0260-exam-forecast-score-thresholds]] — 과목별 예상 점수는 서버 계산(1과목 data_modeling×10, 2과목 8토픽 평균×40, ×2점), 과목 40% 미만 과락·70점 합격권·54~68 합격선 근처 (#862)
- [[DEC-0265-prompt-key-enum-single-source]] — 프롬프트 키는 `PromptKey` enum 단일 원본, 관리자 수정에서 키 변경 불가 (#875)
- [[DEC-0267-ai-retry-fallback-by-error-kind]] — LLM 재시도는 연결 실패·429만, 직접 LLM 대체·서킷·선택지 재시도는 `error_kind`로 판정 (#877)
- [[DEC-0275-choice-mode-chip-applies-before-submit]]: 보기 방식 칩은 제출 전이면 지금 문제부터, 제출 뒤면 다음 풀이부터, 생성 겹침 없음, 오답 노트에서 숨김, 바꾸는 곳은 풀이 칩과 설정 (#907, #913, DEC-0261 대체)
- [[DEC-0277-no-dash-middle-dot-server-cleaner]]: 문항과 생성 글에 줄표, 가운뎃점 금지(짝은 용어: 분류, 나열은 쉼표), 프롬프트 맨 앞 규칙 + 서버 ForbiddenPunctuationCleaner, 데이터 표는 스키마 한 곳 (#905)
- [[DEC-0335-stats-analysis-cache-key-schema-version]] — 통계 AI 분석 캐시 키에 형식 버전(현재 v3), 응답 필드·판정 규칙이 바뀌면 버전을 올림 (#1136, DEC-0042 보완)

## 대체된 결정 (역사)
- [[DEC-0194-explanation-working-notes-evidence-priority]] → [[DEC-0361-explanation-no-hidden-notes-claude-structured-output]] — 비노출 메모 칸 > Claude 구조화 출력·기본 thinking, 근거 우선순위는 그대로 (#1232)
- [[DEC-0087-choice-generation-practice-real-mode]] → DEC-0251
- [[DEC-0055-multiple-correct-ai-fallback-save]] → DEC-0250
- [[DEC-0050-result-match-text-choices]] → DEC-0249
- [[DEC-0020-gemini-flash-lite-primary-llm]] → DEC-0029
- [[DEC-0028-realtime-choice-set-with-prefetch]] → DEC-0087
- [[DEC-0029-python-ai-server-primary-gemini-fallback]] → DEC-0187
- [[DEC-0032-gemini-key-runtime-from-settings]] → DEC-0133
- [[DEC-0099-explain-model-gemini-3-5-flash-lite]] → null
- [[DEC-0133-encrypted-gemini-key-single-source]] → DEC-0188
- [[DEC-0147-keep-explanation-sheet-while-solving]] → DEC-0154
- [[DEC-0261-real-mode-renamed-new-choices]] → DEC-0275

## 핵심 문서
- [[DOC-0004-ai-implementation-code-trace]] (internal, 2026-11-13 코드 기준) — AI 호출 지도: AI 서버 경로(생성·색인·추천)와 Spring 직접 LLM 경로(해설·분석), 연결 우선순위 대체. 열린 질문: 루트 문서의 통신 구조와 실제 경로 차이

## 관련 이슈
- [[ISS-0574-concept-ai-choice-answer-cross-verification]] (resolved, #1251, PR #1252): AI 개념 보기 정답 교차 검증 추가, 운영 대상 문항 0개라 현재 안전망. 완료 리포트 [[ISS-0574-concept-ai-choice-answer-cross-verification-report]]
- [[ISS-0573-explanation-backfill-sets-per-run-24]] (resolved, #1248, PR #1249): 해설 재생성 대기 약 1,830세트 > 백필 1회 6 > 24세트(10분 간격 유지), 배포 후 created=24. 완료 리포트 [[ISS-0573-explanation-backfill-sets-per-run-24-report]]
- [[ISS-0571-question-data-audit-registration-checks]] (resolved, #1236, PR #1242·#1243): 경로별 검사 부재 > 저장 시 정리·규칙 8·개념 고정 보기만·미리보기 DML 제외, 1,545문항 전수 점검 861건 수정(정답 키 0). 338cad52 Oracle 실측·AI 개념 보기 경로 결정 남음. 완료 리포트 [[ISS-0571-question-data-audit-registration-checks-report]]
- [[ISS-0568-claude-explanation-refusal-empty-structured-output]] (resolved, #1232, PR #1237): AI 해설 11-23 이후 0건 > `workingNotes` 거절·`stop_reason` 미확인·재생성 조건, 배포 후 실패 세트 891개 재생성. 완료 리포트 [[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]
- [[ISS-0566-dead-quiz-session-prefetch-removed]] (resolved, #1224, PR #1228): `QuizSessionService`·`PrefetchService` 삭제(동작 변화 없음). 완료 리포트 [[ISS-0566-dead-quiz-session-prefetch-removed-report]]
- [[ISS-0555-server-performance-reliability-cost]] (resolved, #1187, PR #1194): 벡터 검색 5초 + 서킷, 운영 응답 본문 로그 끔, 알림 팬아웃 묶음, 오류 해설 하루 50회. 완료 리포트 [[ISS-0555-server-performance-reliability-cost-report]]
- [[ISS-0496-daily-set-free-trial-sql-ai]] (resolved, #992): 무료 회원 세트 문제 AI 해설 허용
- [[ISS-0479-sqld-real-format-trap-questions]] (resolved, GitHub #834): 실제 SQLD 출제 형식(결과 행 수, 오류 나는 SQL) 과 함정 문제 92개 등록, 결과 표 해설 지시문 교체, 개념형 AI 세트 8개 내림
- [[ISS-0478-web-solving-ignores-fresh-choice-mode]] (resolved, GitHub #913): 웹 풀이가 AI 새 보기 설정을 무시함, 설정 이름 옛 표기, 칩 없음
- [[ISS-0475-choice-mode-switch-current-question]] (resolved, GitHub #907): 보기 방식 바꾸면 지금 문제부터 바로 적용, 오답 노트에서는 칩 숨김
- [[ISS-0474-question-format-rule-forbidden-punctuation]] (resolved, GitHub #905): 문제 형식 규칙 하네스: 줄표 금지, 표는 스키마 한 곳, SQL 서식, 운영 데이터와 프롬프트 정리
- [[ISS-0467-server-audit-llm-limit-osiv-choice-set-cache]] (resolved, GitHub #879) — 서버 전체 점검: AI 코멘트 LLM 호출 제한, OSIV DB 커넥션 점유, 내린 보기 묶음 채점, 설정 캐시, 예외 원문 노출
- [[ISS-0460-ai-analysis-forecast-concept-links]] (resolved, GitHub #862) — 통계 AI 분석 보강: 과목별 예상 점수, 개념 바로 가기, 빈 데이터 안내, 세션 코멘트 개편
- [[ISS-0464-admin-prompt-key-single-source]] (resolved, GitHub #875) — 관리자 프롬프트 수정 화면 키 목록 누락으로 저장 시 키가 바뀜, 프롬프트 키 한 곳으로
- [[ISS-0466-llm-duplicate-billing-retry-fallback]] (resolved, GitHub #877) — LLM 호출 중복 과금: 응답 시간 초과 재시도와 서버 대체 호출 겹침, AI 서버 키 보호
- [[ISS-0451-result-table-choices-fabricated-unvalidated-sets]] (resolved, GitHub #828) — 결과 표 오답을 AI가 지어냄, 미검증 세트 저장, 직접 실행해보기에 결과 JSON
- [[ISS-0357-choice-set-ai-server-half-failing]] (open, GitHub #575) — 선택지 생성 AI 서버 호출 절반 실패, 원인 조사
- [[ISS-0412-ai-explanation-quality-cost-optimization]] (resolved, GitHub #699) — AI 해설 품질, 호출 빈도, 비용 최적화와 해설 시트 정리
- [[ISS-0015-gemini-primary-ollama-fallback]] (resolved, GitHub #16) — AI 클라이언트를 Gemini 2.0 Flash-Lite 기반으로 전환, Ollama Fallback 구조
- [[ISS-0024-admin-pages-ai-redis-settings]] (resolved, GitHub #30) — 관리자 페이지 전체 구현 및 AI 서버 Redis 설정 연동
- [[ISS-0029-realtime-ai-choice-set-prefetch]] (resolved, GitHub #39) — 실시간 AI 선택지 세트 생성 및 프리페치 아키텍처
- [[ISS-0033-gemini-key-dynamic-db-redis]] (resolved, GitHub #47) — Gemini API Key를 DB·Redis에서 동적 관리
- [[ISS-0042-sse-choice-generation-submit-flow]] (resolved, GitHub #69) — 선택지 생성 SSE 엔드포인트 부재와 제출 플로우의 구 테이블 참조
- [[ISS-0044-topic-analysis-ai-comment-api]] (resolved, GitHub #71) — 통계 화면용 토픽별 분석·AI 코멘트 API 부재
- [[ISS-0046-sse-submit-fe-integration-guide]] (resolved, GitHub #78) — SSE 선택지 생성·제출 플로우(#69) FE 연동 가이드 — FE/BE 불일치
- [[ISS-0047-topic-analysis-ai-comment-impl]] (resolved, GitHub #79) — "내 실력, 한눈에" 통계 화면용 토픽별 분석·AI 코멘트 API 구현
- [[ISS-0058-ai-choice-body-result-text]] (resolved, GitHub #103) — AI 선택지 body에 SQL 대신 실행 결과 텍스트가 와서 검증 전체 실패, 화면은 스피너 고착
- [[ISS-0062-ai-only-choices-mismatch-question-type]] (resolved, GitHub #108) — `AI_ONLY` 문제의 선택지가 SQL이라 "실행 결과로 올바른 것은?" 지문과 맞지 않음
- [[ISS-0063-result-match-policy]] (resolved, GitHub #110) — "실행 결과로 올바른 것은?" 유형을 위한 `RESULT_MATCH` 정책 부재
- [[ISS-0066-ai-only-equivalent-sql-multiple-correct]] (resolved, GitHub #114) — AI_ONLY 정책의 SQL 동치 유형 문제에서 MULTIPLE_CORRECT가 3회 재시도 내내 반복
- [[ISS-0073-ai-server-401-env-file-missing]] (resolved, GitHub #125) — Python AI 서버 호출이 매번 401 Unauthorized
- [[ISS-0074-anti-equivalence-prompt-v4]] (resolved, GitHub #126) — generate_choice_set 동치 SQL 패턴 금지 프롬프트 개선
- [[ISS-0076-ai-metadata-model-field-mismatch]] (resolved, GitHub #132) — Python AI 서버 GenerationMetadata `model` 필드명 불일치로 파싱 오류
- [[ISS-0100-ai-comment-session-feedback-step-merge]] (resolved, GitHub #181) — 퀴즈 결과 AI 분석 — 세션 단위 피드백과 Step 통합
- [[ISS-0111-choice-generation-loading-sparkles]] (resolved, GitHub #196) — 선택지 생성 중 로딩 UI를 Sparkles 아이콘·문구로 개선
- [[ISS-0131-markdown-rendering-ai-text]] (resolved, GitHub #237) — AI 피드백·해설·지문의 Markdown 서식이 깨져 보임
- [[ISS-0132-result-match-registered-as-ai-only]] (resolved, GitHub #242) — "실행 결과로 올바른 것은?" 문제가 `AI_ONLY`로 등록돼 선택지가 SQL 쿼리로 생성됨
- [[ISS-0133-markdown-guide-for-ai-content]] (resolved, GitHub #243) — AI 생성 콘텐츠가 마크다운을 쓰지 않아 가독성이 떨어짐
- [[ISS-0134-rag-personalized-recommendation]] (resolved, GitHub #248) — 문제 추천이 완전 랜덤이라 풀이 기록이 반영되지 않음
- [[ISS-0135-admin-qdrant-embedding-index-page]] (resolved, GitHub #250) — Qdrant 임베딩 색인 상태를 관리자가 확인·재색인할 수 없음
- [[ISS-0137-home-recommendation-missing-member-uuid]] (resolved, GitHub #253) — 홈 AI 추천이 오답 기록과 무관하게 항상 랜덤
- [[ISS-0139-ai-qdrant-env-prod-config]] (resolved, GitHub #256) — prod `passql-ai`가 `localhost`로 Qdrant에 접속해 연결 실패
- [[ISS-0153-recommendation-refresh-session-dedupe]] (resolved, GitHub #284) — 홈 AI 추천 새로고침을 눌러도 같은 문제가 나옴
- [[ISS-0166-sse-async-dispatch-access-denied]] (resolved, GitHub #310) — SSE async dispatch에서 Spring Security Access Denied로 선택지 생성 실패
- [[ISS-0167-choice-generation-practice-real-mode]] (resolved, GitHub #313) — 문제풀이 선택지 생성 모드를 연습/실전으로 분리
- [[ISS-0199-ai-explain-always-unavailable]] (resolved, GitHub #354) — AI 해설이 항상 '일시적으로 사용 불가'로 표시됨 (기능 미구현)
- [[ISS-0201-ai-explain-model-compare-prompt]] (resolved, GitHub #356) — AI 해설 모델 비교(lite 3종)와 프롬프트 보완
- [[ISS-0203-odd-one-out-choice-gen-fails]] (resolved, GitHub #358) — 추천 문제 ODD_ONE_OUT 선택지 생성이 37초 뒤 실패함
- [[ISS-0207-ai-explain-sheet-markdown-symbols]] (resolved, GitHub #362) — AI 해설 시트에 마크다운 기호(**, `, *)가 그대로 노출됨
- [[ISS-0208-concept-choice-prompt-v2-quality]] (resolved, GitHub #363) — 개념 문제 AI 선택지 품질 개선 — 정확하고 변별력 있게
- [[ISS-0210-stats-ai-analysis-backticks]] (resolved, GitHub #365) — 통계 AI 영역 분석에 마크다운 백틱이 그대로 노출됨
- [[ISS-0244-qdrant-orphan-vectors-index-mismatch]] (resolved, GitHub #412) — 임베딩 색인 불일치 — Qdrant 237 vs 활성 문제 192, 미색인 2
- [[ISS-0251-similar-questions-api-todo-500]] (resolved, GitHub #442) — 유사 문제 API가 미구현(TODO)이라 매번 500 — 결과 화면 유사 문제 섹션이 항상 숨겨짐
- [[ISS-0269-ai-stub-removal-settings-unify]] (resolved, GitHub #463) — AI 서버 미사용 스텁·설정 경로 혼재·문서 불일치
- [[ISS-0298-gemini-key-single-source-encrypted]] (resolved, GitHub #492) — Gemini API 키 원본이 두 곳이고 DB·Redis에 평문 저장
- [[ISS-0301-ai-explanation-persist-pregenerate]] (resolved, GitHub #496) — AI 해설이 영구 저장되지 않고 오답 해설을 매번 기다려야 함
- [[ISS-0319-ai-explanation-format-speed-ux]] (resolved, GitHub #521) — AI 해설 형식, 품질, 속도와 해설 화면 UX 개편
- [[ISS-0330-stale-explanation-sheet-empty-result]] (resolved, GitHub #538) — 풀이 중 이전 문제 해설 시트가 남고, 빈 결과 보기가 오류처럼 보임
- [[ISS-0343-daily-set-question-quality-audit]] (resolved, GitHub #555) — 오늘의 세트 문제 품질 점검 — 동일 보기, 해설 오류, 보기 순서
- [[ISS-0344-admin-dashboard-stats-ai-cost]] (resolved, GitHub #557) — 관리자 대시보드 통계 그래프, 접속자 집계, AI 사용량과 비용
- [[ISS-0345-cheapest-model-per-feature-benchmark]] (resolved, GitHub #558) — 기능별 최저가 모델 실측 비교
- [[ISS-0349-ai-server-blue-green-deploy]] (resolved, GitHub #564) — AI 서버 배포를 백엔드와 같은 무중단(blue/green)으로 전환
- [[ISS-0352-ai-stats-comment-no-activity-today]] (resolved, GitHub #567) — AI 영역 분석이 오늘 푼 기록을 두고 '10월 21일 이후 활동이 없다'고 서술
- [[ISS-0370-admin-prompt-version-management]] (resolved, GitHub #615) — 관리자 프롬프트 삭제·버전 diff·롤백·변경 이력·테스트 결과 보관이 없음
- [[ISS-0371-admin-embedding-index-management]] (resolved, GitHub #616) — 관리자 임베딩 색인 관리 — 재색인이 동기 호출이라 진행률이 없고 실패 재시도·이력이 없음
- [[ISS-0410-claude-api-provider-switch]] (resolved, GitHub #688) — Claude API provider 전환 지원 (AI)
- [[ISS-0411-ai-connections-multi-key-fallback]] (resolved, GitHub #695) — AI 연결 관리 — 다중 API 키, 우선순위, fallback
- [[ISS-0414-odd-one-out-choice-generation-fails]] (resolved, GitHub #704) — '결과가 다른 것' 유형 선택지 생성이 항상 실패
- [[ISS-0416-choice-set-prompts-claude-gemini]] (resolved, GitHub #710) — 선택지 생성 프롬프트 Claude·Gemini 공통 개선
- [[ISS-0417-sequential-execution-explanation-errors]] (resolved, GitHub #716) — AI 해설 차례 실행 문제 근거 오류와 재발 방지
- [[ISS-0418-gemini-fallback-model-3-1-flash-lite]] (resolved, GitHub #719) — Gemini 대체 모델 `gemini-3.1-flash-lite`로 변경
- [[ISS-0419-ai-only-choice-answer-result-feedback]] (resolved, GitHub #720) — 일반 SQL 선택지 생성 — 기준 실행 결과 제공, 재시도 실행 결과 피드백
- [[ISS-0435-concept-ai-only-49-rewrite-curated]] (resolved, GitHub #767) — AI 선택지 개념 문제 49개 — 정답 오류와 의미 없는 보기, 고정 보기 문제로 재작성
