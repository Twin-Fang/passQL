---
type: decision
id: DEC-0363
created: 2026-11-30
reviewed: null
topics: [ai, practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0568-claude-explanation-refusal-empty-structured-output]]", "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]", "[[DEC-0146-structured-explanation-once-per-set]]", "[[DEC-0195-targeted-regeneration-without-version-bump]]"]
---

# DEC-0363: 실패 3회를 다 쓴 해설 세트도 실패 20초 뒤 사용자 조회 1회로 다시 만들고(세트당 분당 최대 3회), 10분 백필은 3회 미만 세트만 맡는다

## 문제 정의 (Context)
해설 재생성 조건이 「실패 3회 미만」 하나라, 10분 백필이 3회를 다 쓰면 사용자가 「다시 시도」를 눌러도 50ms대로 영구 실패했다 (GitHub #1232).

## 결정 (Decision)
- 사용자 조회: FAILED이고 실패 뒤 `FAILED_RETRY_COOLDOWN_SECONDS = 20`이 지났으면 상한에 도달했어도 한 번 다시 맡는다.
- 대기 시간으로 세트당 1분 최대 3회 제한.
- 10분 백필은 지금처럼 실패 3회 미만만.

## 검토한 대안 (Alternatives)
- 이슈 본문의 다른 선택지 "다시 시도 버튼을 보여 주지 않는다": 고르지 않은 이유는 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 「다시 시도」가 실제로 다시 만든다.

**부정**
- 사용자 조회마다 유료 호출이 생길 수 있음(대기 시간으로 상한). 그 밖은 논의 기록 없음.

## 영향 범위 (Scope)
`ChoiceExplanationService`, `QuestionChoiceSetRepository` 맡기 조건.

## 출처 (References)
- GitHub #1232 리포트 댓글 「재생성 조건」·「핵심 구현」(PR #1237)
