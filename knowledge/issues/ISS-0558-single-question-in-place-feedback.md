---
type: issue
id: ISS-0558
created: 2026-11-29
topics: [practice]
symptoms: ["단일 문제 채점 결과 화면", "묶음 풀이 하단 바 피드백과 다름", "오늘의 세트 결과 상단 닫기 없음", "OX 머리 불꽃 아이콘"]
root_cause: "같은 제출인데 단일 문제만 별도 「채점 결과」 화면으로 넘어가 묶음 풀이(하단 피드백 바)와 감각이 달랐다"
status: resolved
resolution: "[[ISS-0558-single-question-in-place-feedback-report]]"
related: ["[[ISS-0558-single-question-in-place-feedback-report]]", "[[DEC-0356-single-question-in-place-feedback]]", "[[ISS-0550-practice-flow-submit-stuck-next-action]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1199"
---

# ISS-0558: 단일 문제 정답 피드백을 하단 바로 통일, 결과 화면 닫기와 OX 머리 정리

GitHub #1199. 앱 전체 다듬기 2차(#1182에서 미룸).

## 증상
- 같은 「제출」인데 묶음 풀이는 하단 바 피드백, 단일 문제는 「채점 결과」 화면으로 넘어감.
- 홈 '이미 완료' 카드로 연 오늘의 세트 결과에 상단 닫기가 없음.
- OX 퀴즈 머리에 불꽃 아이콘이 직접 들어가 있음(불꽃은 최신 경향 전용).

## 재현 조건
단일 문제 제출, 홈 완료 카드 > 오늘의 세트 결과, OX 퀴즈 진입.

## 조사 기록
- 2026-11-29: 이슈 본문 제안대로 단일 문제도 하단 피드백 바 + 해설 시트로 통일하기로 함 — [[DEC-0356-single-question-in-place-feedback]].

## 근본 원인
제출 피드백 방식이 풀이 종류마다 따로 만들어졌다.
