---
type: completion-report
id: ISS-0573
created: 2026-12-01
topics: [ai]
status: resolved
resolves: "[[ISS-0573-explanation-backfill-sets-per-run-24]]"
related: ["[[DEC-0363-failed-explanation-user-retry-after-cooldown]]", "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1248#issuecomment-7284500285"
---

# ISS-0573 완료 리포트: 해설 백필 1회 처리량 6 > 24세트 (10분 간격 유지)

GitHub #1248 리포트 댓글 기준. PR #1249, 배포 PR #1250. 사용자 승인 변경.

## 해결 방법
`server/PQL-Web/.../scheduler/ChoiceExplanationBackfillScheduler.java`: `SETS_PER_RUN` 6 > 24.

이유(리포트 「왜 이렇게 했나」):
- 모델 Claude Haiku 5.5라 호출 비용 작음, 세트당 4~8초 > 24세트도 1회 약 3분.
- 스케줄러가 스레드 풀이라 길어져도 다른 예약 작업(푸시·오늘의 세트 확정 등)을 막지 않음.
- 예상 약 13시간 안에 소진. 그사이 사용자가 열면 그 자리에서 생성.

다른 처리량·간격 비교는 논의 기록 없음. 일시적 백로그 소진용 값 조정이라 결정 노트는 만들지 않음.

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- `./gradlew :PQL-Web:test` 통과.
- 배포 후 첫 실행(01:18~01:21) `[choice explanation] backfill done : created=24`, 세트당 4~9초, 형식 위반 1건은 2회차 생성, ERROR 없음.

## 재발 방지
백로그가 다 빠진 뒤 24세트를 유지할지는 논의 기록 없음.

## 교훈
대량 재생성이 필요하면 백필 1회 처리량(`SETS_PER_RUN`)과 세트당 소요 시간을 함께 보고 한 회차가 간격(10분) 안에 끝나는지 확인.
