---
type: completion-report
id: ISS-0552
created: 2026-11-29
topics: [practice, concept-learning]
status: resolved
resolves: "[[ISS-0552-mock-exam-past-exam-guide-concept-polish]]"
related: ["[[DEC-0352-app-wide-polish-standards]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1184#issuecomment-7256415752"
---

# ISS-0552 완료 리포트: 무료 결과에도 다음 공부 1개, 기출 ↔ 가채점 닫아서 돌아가기, 개념 단원 끝 다음 행동

GitHub #1184 리포트 댓글 기준. PR #1195, 배포 PR #1196.

## 해결 방법
- 서버: 무료 모의고사 결과도 `nextStep` 유지 > 앱 「다음 공부」 카드. 문항 해설에 토픽 UUID(API 계약·웹 타입 갱신).
- 체험 뒤에도 학습 가능 회차는 안내 화면(학습 모드)으로, 자물쇠 없음. 입구 「최신 기출 무료」, 무료는 기출 복원 탭 먼저.
- 기출 ↔ 가채점 왕복 시 이전 화면이면 닫아서 돌아감(`router/previous_route.dart`), 이름 「가채점」.
- 해설 필터 버튼 항상 표시·제목 번호 일치, 틀린 문항에 개념 링크.
- 회차 행 학습 진도, 로드맵 즉시 갱신, 개념 단원 끝 「이 단원 문제 풀기」·「다음 단원」.
- 시험 안내 강조 상자 1개, 학습 가이드 한 색 타일·부제 제거, 순차 연출 제거. 시험 안내·일정 데이터 keepAlive.

## 근본 원인 (확정)
서버 무료 응답 nextStep 비움, 앱의 canStudy·진도·이전 화면 판정 누락.

## 재발 방지
- 서로 오가는 화면은 `previous_route.dart`의 이전 화면 판정으로 새로 쌓지 않는다(2차 #1197에서 `isPreviousRouteLocation`으로 공용화).

## 교훈
- 무료·PRO 분기에서 무료 응답 필드를 비우면 앱이 막다른 길이 된다. 무료에도 다음 행동 1개는 남긴다.
