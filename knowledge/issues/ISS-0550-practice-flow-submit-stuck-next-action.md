---
type: issue
id: ISS-0550
created: 2026-11-29
topics: [practice]
symptoms: ["제출 버튼 로딩 멈춤", isSubmitting, question_providers.dart, "결과 화면 닫기뿐", "다음 행동 없음", "평균 시간 0초", "잠금화면 한 문제 더 실패", "OX 빈 상태 막다른 길", "나가기 버튼 이름 제각각", "풀 문제 0개 오류 화면"]
root_cause: "제출 성공 뒤 isSubmitting 을 되돌리지 않았고, 끝나는 화면마다 다음 공부로 잇는 공통 규칙·버튼이 없었다"
status: resolved
resolution: "[[ISS-0550-practice-flow-submit-stuck-next-action-report]]"
related: ["[[ISS-0550-practice-flow-submit-stuck-next-action-report]]", "[[DEC-0352-app-wide-polish-standards]]", "[[ISS-0558-single-question-in-place-feedback]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1182"
---

# ISS-0550: 문제 풀이 흐름 다듬기 — 제출 멈춤, 결과 다음 행동, 빈 상태

GitHub #1182. 앱 전체 점검(2026-11-29) 문제 풀이 영역.

## 증상
- 결과 화면에서 뒤로 오면 제출 버튼이 계속 로딩이라 다시 제출할 수 없음.
- 단일 문제 결과에 「닫기」뿐, 챕터·오늘의 세트 결과도 다음 공부 버튼 없음(랜덤 요약만 계속 풀기).
- 모의고사 학습 이어 풀기 평균 시간이 0초 문항 때문에 짧게 나옴.
- 잠금화면 「한 문제 더」 실패 시 안내 없이 사라짐, OX 퀴즈 빈 상태가 막다른 길, 풀 문제 0개가 오류 화면.
- 결과 나가기 버튼이 완료·닫기·홈으로·그만 풀기로 제각각, 응원·느낌표 문구.

## 재현 조건
문제 제출 > 결과 화면 > 뒤로가기, 각 결과·빈 상태 화면 진입.

## 조사 기록
- 2026-11-29: 단일 문제 피드백 방식 통일은 파일이 겹쳐 2차(#1199)로 미룸.

## 근본 원인
제출 상태 미복원과 "끝나는 화면 = 다음 행동" 기준 부재.
