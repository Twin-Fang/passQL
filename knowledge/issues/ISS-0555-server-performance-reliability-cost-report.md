---
type: completion-report
id: ISS-0555
created: 2026-11-29
topics: [ops-infra, ai, notification, progress-stats]
status: resolved
resolves: "[[ISS-0555-server-performance-reliability-cost]]"
related: ["[[ISS-0561-discussion-hot-score-postgresql-timestampdiff]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1187#issuecomment-7256419209"
---

# ISS-0555 완료 리포트: 벡터 검색 5초 + 서킷, 운영 응답 본문 로그 끔, 알림 팬아웃 묶음, 오류 해설 하루 50회

GitHub #1187 리포트 댓글 기준. PR #1194, 배포 PR #1196. API 계약 변경 없음.

## 해결 방법
- 벡터 검색(추천·색인 상태·고아 정리) 전용 5초 RestTemplate + resilience4j 서킷 `vectorSearch`.
- 운영 응답 본문 로그 끔(`max-response-body-size: 0`, dev 는 4096 유지).
- 자동 알림 푸시를 규칙당 팬아웃 이벤트 1건으로 묶음. 스케줄 풀 4.
- SQL 오류 해설: 서버 재실행 오류로 프롬프트·캐시, 회원당 하루 50회(초과 429 `RATE_LIMITED`).
- 통계 AI 분석 실패 10분 캐시 + Redis 단일 생성.
- `/api/progress` 회원별 60초 캐시(제출 커밋 뒤 무효화), 홈 오늘의 세트 N+1 제거, 순위 상위 100 + 내 순위 COUNT, 토론 집계 변경분만 저장·벌크 삭제, 토픽 트리 N+1 제거.

## 근본 원인 (확정)
긴 타임아웃 클라이언트 공유, 기본값 실행기·스케줄 풀, 클라이언트 입력 캐시 키, 매 요청 집계.

## 재발 방지
- AI 서버 호출은 경로 성격(짧은 검색 vs 긴 생성)별로 클라이언트·타임아웃·서킷을 나눈다.
- 순위를 상위 N으로 줄이면 전체 인원 표시가 틀어진다 > #1200에서 `totalParticipants` 추가([[ISS-0559-ranking-total-daily-counter-recommendation]]).

## 교훈
- 네이티브 SQL 을 손대면 운영 DB(PostgreSQL) 문법인지 확인한다. 이 배포 직후 `TIMESTAMPDIFF` 오류가 났다(#1202).
