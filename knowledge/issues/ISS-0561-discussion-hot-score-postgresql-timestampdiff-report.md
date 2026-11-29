---
type: completion-report
id: ISS-0561
created: 2026-11-29
topics: [community, ops-infra]
status: resolved
resolves: "[[ISS-0561-discussion-hot-score-postgresql-timestampdiff]]"
related: ["[[ISS-0555-server-performance-reliability-cost]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1202#issuecomment-7256449834"
---

# ISS-0561 완료 리포트: 경과 초 계산을 EXTRACT(EPOCH FROM (now - last_activity_at))로

GitHub #1202 리포트 댓글과 PR #1203 본문 기준(https://github.com/Twin-Fang/passQL/pull/1203).

## 해결 방법
- 토론 인기 점수 일괄 재계산의 경과 초 계산을 MySQL `TIMESTAMPDIFF` > PostgreSQL `EXTRACT(EPOCH FROM (now - last_activity_at))`.
- 검증: `./gradlew build` 통과, 운영 DB 읽기 전용 세션에서 새 식 SELECT 검증(값 계산 정상, 데이터 변경 없음).

## 근본 원인 (확정)
운영 DB(PostgreSQL)에 없는 MySQL 전용 함수를 네이티브 SQL 에 썼다.

## 재발 방지
- 네이티브 SQL 은 PostgreSQL 문법으로 쓰고, 배포 후 스케줄러 로그를 실측한다.

## 교훈
- 빌드·테스트가 통과해도 네이티브 SQL 방언 오류는 운영 DB 에서만 드러날 수 있다. 배포 직후 운영 로그 확인이 이번에 잡았다.
