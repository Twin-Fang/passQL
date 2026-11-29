---
type: completion-report
id: ISS-0558
created: 2026-11-29
topics: [practice]
status: resolved
resolves: "[[ISS-0558-single-question-in-place-feedback]]"
related: ["[[DEC-0356-single-question-in-place-feedback]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1199#issuecomment-7256440531"
---

# ISS-0558 완료 리포트: 단일 문제도 하단 피드백 바 + 해설 시트, OX 머리 회색 「N연속 정답」

GitHub #1199 리포트 댓글과 PR #1206 본문 기준(https://github.com/Twin-Fang/passQL/pull/1206). 배포 PR #1209.

## 해결 방법
- 단일 문제 제출 뒤 「채점 결과」 화면으로 넘어가지 않고 챕터 풀이와 같은 하단 피드백 바 + 해설 시트(닫기 / 다음 문제 풀기) — [[DEC-0356-single-question-in-place-feedback]].
- 실행 결과 비교는 본문에, 유사 문제는 본문 맨 아래.
- 오늘의 세트 결과 상단 닫기.
- OX 머리 불꽃·주황 배지 > 회색 「N연속 정답」.

## 근본 원인 (확정)
풀이 종류별로 피드백 방식이 따로였다.

## 재발 방지
- 새 풀이 화면도 제출 피드백은 하단 바 + 해설 시트를 쓴다.

## 교훈
논의 기록 없음.
