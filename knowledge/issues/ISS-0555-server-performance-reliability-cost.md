---
type: issue
id: ISS-0555
created: 2026-11-29
topics: [ops-infra, ai, notification, progress-stats]
symptoms: ["벡터 검색 RestTemplate 300초", "서킷 없음", "요청 스레드 5분 묶임", "2xx 응답 본문 INFO 로그", "자동 알림 실행기 거절", "푸시 누락", "스케줄러 스레드 1개 공유", "SQL 오류 해설 캐시 키 errorMessage", "LLM 매번 호출", "AI 분석 파싱 실패 재과금", "/api/progress 집계 8개", "오늘의 세트 N+1", "순위 전체 조회", "토픽 트리 N+1"]
root_cause: "벡터 검색이 LLM 생성용 긴 타임아웃 클라이언트를 공유했고, 로그·실행기·스케줄 풀·캐시 키·집계 쿼리가 운영 규모를 고려하지 않은 기본값이었다"
status: resolved
resolution: "[[ISS-0555-server-performance-reliability-cost-report]]"
related: ["[[ISS-0555-server-performance-reliability-cost-report]]", "[[ISS-0561-discussion-hot-score-postgresql-timestampdiff]]", "[[ISS-0559-ranking-total-daily-counter-recommendation]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1187"
---

# ISS-0555: 서버 성능, 신뢰성, 비용 다듬기 — AI 호출 제한, 로그, 알림, 스케줄러, 집계 쿼리

GitHub #1187. 앱 전체 점검(2026-11-29) 서버 영역(AI 서버는 문제 없음).

## 증상
- 추천·유사 문제(벡터 검색)가 LLM 생성과 같은 RestTemplate(운영 300초)을 쓰고 서킷 없음 > AI 서버가 멈추면 요청 스레드가 최대 5분 묶임.
- 로그 필터가 2xx 응답 본문을 마스킹 없이 INFO 로 남김(이메일, 커뮤니티 글, 관리자 HTML).
- 자동 알림이 회원마다 비동기 작업을 만들고 실행기는 2스레드·대기 100건·초과 거절 > 대상이 많으면 푸시가 빠짐.
- 스케줄러 16개가 스레드 1개를 공유 > 해설 백필 중 예약 푸시·오늘의 세트 확정이 밀림.
- SQL 오류 해설 캐시 키가 클라이언트 errorMessage 라 매번 LLM 호출, 일일 상한 없음.
- 통계 AI 분석 파싱 실패를 캐시하지 않아 매번 재과금, 동시 요청 중복 생성.
- `/api/progress` 집계 8개 매 요청, 홈 오늘의 세트 N+1, 순위 전체 조회, 토론 집계 전체 저장, 공개 토픽 트리 N+1.

## 재현 조건
AI 서버 응답 지연, 자동 알림 대상 다수, 해설 백필과 예약 작업 동시 실행.

## 조사 기록
- 2026-11-29: 코드 점검으로 분류. 배포 후 운영 로그에서 토론 인기 점수 갱신 오류 발견 > #1202([[ISS-0561-discussion-hot-score-postgresql-timestampdiff]]).

## 근본 원인
경로별 타임아웃·서킷 분리 없음, 운영 규모에 맞지 않는 실행기·스케줄 풀·캐시 키·집계 방식.
