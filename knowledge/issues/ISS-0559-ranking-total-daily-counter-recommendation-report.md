---
type: completion-report
id: ISS-0559
created: 2026-11-29
topics: [progress-stats, community, ops-infra]
status: resolved
resolves: "[[ISS-0559-ranking-total-daily-counter-recommendation]]"
related: ["[[ISS-0555-server-performance-reliability-cost]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1200#issuecomment-7256441551"
---

# ISS-0559 완료 리포트: 순위 응답 totalParticipants, RedisWindowCounter 공통화, 추천 IN 조회

GitHub #1200 리포트 댓글과 PR #1207 본문 기준(https://github.com/Twin-Fang/passQL/pull/1207). 배포 PR #1209.

## 해결 방법
- 오늘의 세트 순위 응답 `totalParticipants`, 앱 머리말이 실제 전체 인원 표시(API 계약·웹 타입·앱 모델 갱신).
- Redis 하루 카운터 공통 부품 `RedisWindowCounter`(의견·토론 글·사진·AI 오류 해설, 동작 동일).
- 추천 문제 조회 N+1 제거(문제·토픽 IN 조회 2회).
- 웹 토론 빈 목록 문구를 앱과 통일, 버튼 「문제 풀러 가기」 상수화.

## 근본 원인 (확정)
상위 N 축소 때 전체 인원 필드 누락, 카운터 복사, 건별 조회.

## 재발 방지
- 하루 상한이 새로 필요하면 `RedisWindowCounter`를 쓴다.

## 교훈
- 목록을 상위 N으로 자를 때 화면의 "전체 N명" 같은 파생값이 그 목록 길이에 기대고 있는지 확인한다.
