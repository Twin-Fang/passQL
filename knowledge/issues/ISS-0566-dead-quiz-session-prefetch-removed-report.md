---
type: completion-report
id: ISS-0566
created: 2026-11-30
topics: [ai, practice]
status: resolved
resolves: "[[ISS-0566-dead-quiz-session-prefetch-removed]]"
related: ["[[DEC-0028-realtime-choice-set-with-prefetch]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1224#issuecomment-7270903816"
---

# ISS-0566 완료 리포트: QuizSessionService·PrefetchService 삭제 (동작 변화 없음)

GitHub #1224 리포트 댓글 기준. PR #1228. 사용자 허락 후 삭제.

## 해결 방법
- 삭제: `QuizSessionService.java` 전체(`getQuestionAt`·`createSession`·`submitAnswer`·`completeSession` 모두 호출 0건), `PrefetchService.java` 전체.
- 삭제: 이것만 쓰던 `QuestionRepository.findActiveAiOnlyUuids`, `QuestionChoiceSetRepository.exists...ConsumedAtIsNull`.

## 남긴 것과 이유
- `aiTaskExecutor`, `ChoiceSetGenerationService.generateForQuestion`, `getQuestionEntityOrNull`: 다른 곳에서도 사용.
- `ChoiceSetSource.AI_PREFETCH`, `QUIZ_SESSION_*` ErrorCode: API 계약 enum·DB 저장값이라 유지.
- `QuizSession` 엔티티·저장소: 운영 DB `quiz_session` 테이블 매핑이라 이번 범위에서 제외.

## 검증
- `./gradlew build` 성공(OpenApiContractTest 2, ArchitectureRuleTest 6, ArchitectureRulesTest 16), api-contract 변화 없음. 머지 후 main 동일.

## 교훈
「안 도는 것 같다」는 의심은 호출자 수부터 확인. 삭제 시 API 계약 enum·DB 매핑은 남긴다.
