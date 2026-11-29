---
type: issue
id: ISS-0561
created: 2026-11-29
topics: [community, ops-infra]
symptoms: [TIMESTAMPDIFF, "column \"second\" does not exist", PSQLException, SQLGrammarException, CommunityStatsScheduler, QuestionDiscussionStatsRepository, hot_score, "토론 인기 점수 갱신 실패", "인기순 정렬 안 바뀜"]
root_cause: "토론 인기 점수 일괄 재계산 네이티브 UPDATE 가 MySQL 전용 TIMESTAMPDIFF(SECOND, …)를 썼는데 운영 DB 는 PostgreSQL 이다"
status: resolved
resolution: "[[ISS-0561-discussion-hot-score-postgresql-timestampdiff-report]]"
related: ["[[ISS-0561-discussion-hot-score-postgresql-timestampdiff-report]]", "[[ISS-0555-server-performance-reliability-cost]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1202"
---

# ISS-0561: 토론 인기 점수 갱신이 PostgreSQL 에서 실패 (TIMESTAMPDIFF)

GitHub #1202. #1187 배포(2026-11-29 21:48 KST) 뒤 운영 로그 실측(QA)에서 발견.

## 증상
토론 인기 점수 갱신 스케줄러가 5분마다 실패, 인기순(`hot_score`) 정렬이 갱신되지 않음. 운영 로그(passql-back-green, 21:49:13 KST):

```
[community] discussion stats refresh failed
org.postgresql.util.PSQLException: ERROR: column "second" does not exist
```

## 재현 조건
#1187 이 들어간 서버를 PostgreSQL 로 실행 > 5분 주기 `CommunityStatsScheduler`.

## 조사 기록
- 2026-11-29: `QuestionDiscussionStatsRepository.java:43` 네이티브 UPDATE 의 `TIMESTAMPDIFF(SECOND, last_activity_at, ?)` 확인.

## 근본 원인
네이티브 SQL 에 MySQL 전용 함수 사용.
