---
type: issue
id: ISS-0573
created: 2026-12-01
topics: [ai]
symptoms: ["해설 재생성 대기 세트 1,830개", "해설 백필 2일 소요", "10분마다 6세트", ChoiceExplanationBackfillScheduler, SETS_PER_RUN]
root_cause: "#1232 수정 뒤 다시 만들 해설 세트가 약 1,830개(실패 771 + 미생성 1,059) 쌓였는데 백필이 10분마다 6세트라 소진에 약 2일이 걸렸다"
status: resolved
resolution: "[[ISS-0573-explanation-backfill-sets-per-run-24-report]]"
related: ["[[ISS-0573-explanation-backfill-sets-per-run-24-report]]", "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]", "[[DEC-0363-failed-explanation-user-retry-after-cooldown]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1248"
---

# ISS-0573: 해설 자동 생성 한 번에 처리 개수 늘리기

GitHub #1248 (기능개선, 서버).

## 증상
[[ISS-0568-claude-explanation-refusal-empty-structured-output]](#1232)로 해설 생성이 다시 동작한 뒤, 다시 만들 보기 세트 약 1,830개(2026-12-01 01시 운영 기준). 백필 속도로는 약 2일.

## 재현 조건
운영 백로그 상태. 재현할 오류 없음.

## 근본 원인
`ChoiceExplanationBackfillScheduler` `SETS_PER_RUN` = 6, 10분 간격.
