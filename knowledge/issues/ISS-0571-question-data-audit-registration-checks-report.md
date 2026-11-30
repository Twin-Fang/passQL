---
type: completion-report
id: ISS-0571
created: 2026-11-30
topics: [question-bank, admin, ai]
status: resolved
resolves: "[[ISS-0571-question-data-audit-registration-checks]]"
related: ["[[DEC-0369-concept-questions-curated-only-enforced]]", "[[DEC-0370-save-time-text-line-normalization]]", "[[DEC-0371-preview-excludes-trailing-stem-dml]]", "[[DEC-0372-ai-choice-content-rule-regenerate-not-save]]", "[[DEC-0368-result-table-choices-json-rows-not-figure]]", "[[DEC-0228-concept-ai-only-rewritten-as-curated]]", "[[ISS-0570-result-table-choices-in-figure-viewer-broken-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1236#issuecomment-7279053695"
---

# ISS-0571 완료 리포트: 저장 시 글 정리, 형식 규칙 8, 개념 문제 고정 보기만, 미리보기 지문 DML 제외, 활성 1,545문항 전수 점검(861건 수정, 정답 키 변경 0)

GitHub #1236 리포트 댓글 기준. PR #1242, #1243 + 운영 데이터.

## 해결 방법
- **저장 시 정리**: `TextLineNormalizer`(PQL-Common, 신규) CRLF > LF·앞 빈 줄·끝 공백 제거, `Question`·`QuestionChoiceSetItem` `@PrePersist`/`@PreUpdate` — [[DEC-0370-save-time-text-line-normalization]].
- **형식 규칙 8**(`QuestionFormatRule`, `QuestionFormatViolationReason`): `CHOICE_LABEL_ONLY`, `CHOICE_NUMBER_PREFIX_DUPLICATED`(자기 키나 지문·그림에 없는 ①~⑳로 시작, 지문·그림 번호를 가리키면 통과), `CHOICE_DRAFT_NOTE`. 가져오기·검수 저장·형식 검사 API 공통.
- **그림 누락 거부**: `QuestionFigureSvgRule`·가져오기 검증 — 지문이 그림을 가리키는데 그림 없으면 거부.
- **AI 보기 내용 검사**: `GeneratedChoiceContentRule`(신규), `ChoiceSetGenerationService` — 실패 세트는 저장 안 하고 재생성 — [[DEC-0372-ai-choice-content-rule-regenerate-not-save]].
- **ORDER BY 경고**: 결과 2행 이상인데 정답 SQL 바깥 ORDER BY 없으면 가져오기 경고(등록은 허용).
- **개념 문제 고정 보기만**: `CuratedChoiceValidator`·`QuestionGenerateService`·`QuestionService`(편집 우회 차단) — [[DEC-0369-concept-questions-curated-only-enforced]].
- **미리보기**: `SchemaPreviewParser` `TO_DATE`·`TO_TIMESTAMP` 날짜 표시, 샘플 끝 지문 DML 구간 제외(PR #1243), `QuestionDetailService`·`MockExamPaper`·`MockExamResultAssembler` 같은 기준 — [[DEC-0371-preview-excludes-trailing-stem-dml]].
- 관리자 등록 가이드(`question-bulk-guide.md`, `question-single-guide.md`)·화면 프롬프트 갱신.
- **운영 데이터**(백업 후 원문 글자 단위 일치 행만, 정답 키 0건 변경): 1차 696건/188문항(SQL 보기 끝 줄바꿈 674보기, 해설 19항목, 지문 3), 후속 165건/55문항(결과 표 그림 18문항 > JSON 행, ORDER BY 없는 실행형 29문항 지문+정답 SQL, 스키마 CRLF 7문항, 미리보기 1).

## 근본 원인 (확정)
이슈 노트 「근본 원인」. 전수 점검(sqlite 근사 468, Oracle 손 계산 496, DUAL 31, 개념형 426, 실행형 124)에서 정답 키 오류 0. CTAS 3건(f59b388c·da2bf296·02cfee35)은 Oracle 21c 문서 기준 현재 정답 맞음.

## 검증
- `:PQL-Web:test`, `:PQL-Domain-Question:test`, `:PQL-Domain-Submission:test` 통과, API 계약 변화 없음(PR 본문).
- 결과 표 18문항 정답 카드 표 행·순서 대조, ORDER BY 29문항 정렬 키 유일성 확인.

## 재발 방지
- `TextLineNormalizer`는 엔티티 훅이라 벌크 UPDATE·네이티브 쿼리에는 적용 안 됨.
- 비활성 옛 형식 보기 세트(그림 + 이름표)는 다시 켜지 않는다.
- 미리보기 제외를 「처음부터 맞추기」로 바꾸면 무관한 12문항 표가 빈다.

## 남은 것
- 338cad52: `REGEXP_LIKE(..., 'i')`에서 `[[:lower:]]`가 대문자도 받는지 Oracle 실측 필요(N이면 정답 B 유지, Y면 C로).
- 뜻이 틀린 해설(화면에 없는 데이터 전제)은 기계 검사 불가 — 신고·사람 검토.
- AI 개념 보기 경로 정답 검증 없음 — 경로 제거·비활성화 결정 필요(기존 AI 개념 보기 문항 데이터·출제는 그대로).

## 교훈
문항 결함은 들어온 경로별로 "어떤 검사가 빠졌나" 표를 먼저 만들면 고칠 지점(정리·규칙·차단)이 갈린다.
