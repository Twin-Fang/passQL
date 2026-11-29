---
type: issue
id: ISS-0559
created: 2026-11-29
topics: [progress-stats, community, ops-infra]
symptoms: ["전체 순위 N명 100명으로 잘림", "오늘의 세트 순위 인원 적게 표시", "Redis 하루 카운터 3곳 복사", getRecommendationsByUuids, "추천 조회 N+1", "웹 토론 빈 목록 문구 앱과 다름"]
root_cause: "#1187 에서 순위를 상위 100명으로 줄이며 전체 인원 값을 응답에 두지 않았고, 하루 카운터·추천 조회는 공통화·일괄 조회 없이 복사·건별 조회였다"
status: resolved
resolution: "[[ISS-0559-ranking-total-daily-counter-recommendation-report]]"
related: ["[[ISS-0559-ranking-total-daily-counter-recommendation-report]]", "[[ISS-0555-server-performance-reliability-cost]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1200"
---

# ISS-0559: 순위 전체 인원, 하루 카운터 공통화, 추천 조회 N+1, 웹 토론 문구

GitHub #1200 (서버·웹). 2026-11-29 점검 후속.

## 증상
- 오늘의 세트 순위를 상위 100명으로 줄이면서(#1187) 앱 머리말 "전체 순위 | N명"이 100명을 넘으면 실제보다 적게 보임.
- Redis 하루 카운터 코드가 3곳(의견, 토론 글, AI 오류 해설)에 복사.
- `QuestionService.getRecommendationsByUuids`가 문제마다 따로 조회(N+1).
- 웹 토론 빈 목록 문구가 앱(#1185)과 다름.

## 재현 조건
오늘의 세트 참여자 100명 초과일 때 순위 화면.

## 조사 기록
- 2026-11-29: 세 번째 복사본(AI 오류 해설 상한, #1187)이 생겨 공통화 기준(3곳) 충족.

## 근본 원인
응답 축소 시 파생 표시값 누락, 복사된 카운터, 건별 조회.
