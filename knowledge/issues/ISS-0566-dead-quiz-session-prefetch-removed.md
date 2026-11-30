---
type: issue
id: ISS-0566
created: 2026-11-30
topics: [ai, practice]
symptoms: ["다음 문제 보기 미리 생성 안 돎", PrefetchService, prefetchNext, QuizSessionService, getQuestionAt, "호출자 0건", "죽은 코드"]
root_cause: "QuizSessionService.getQuestionAt 을 부르는 곳이 레포 전체에 없어, 그 안에서만 불리던 PrefetchService.prefetchNext 도 실제로 돌지 않았다"
status: resolved
resolution: "[[ISS-0566-dead-quiz-session-prefetch-removed-report]]"
related: ["[[ISS-0566-dead-quiz-session-prefetch-removed-report]]", "[[DEC-0028-realtime-choice-set-with-prefetch]]", "[[ISS-0029-realtime-ai-choice-set-prefetch]]", "[[DEC-0251-practice-reuse-random-validated-sets]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1224"
---

# ISS-0566: 호출되지 않는 퀴즈 세션 조회와 다음 문제 보기 미리 생성

GitHub #1224 (백엔드). 2026-11-29 서버 점검에서 발견, 2026-11-30 재확인.

## 증상
- 다음 문제 보기를 미리 만드는 `PrefetchService.prefetchNext`가 실제로 돌지 않는 것으로 보임.

## 근본 원인
`server/PQL-Application/.../QuizSessionService.java > getQuestionAt` 호출자 0건(테스트 포함). 미리 생성은 [[DEC-0028-realtime-choice-set-with-prefetch]](superseded, [[ISS-0029-realtime-ai-choice-set-prefetch]])에서 도입. 진입점이 언제 왜 사라졌는지는 논의 기록 없음.
