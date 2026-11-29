---
type: decision
id: DEC-0355
created: 2026-11-29
reviewed: null
topics: [home]
status: active
supersedes: DEC-0191
superseded_by: null
related: ["[[ISS-0557-home-three-core-sections]]", "[[ISS-0557-home-three-core-sections-report]]", "[[DEC-0191-home-order-readiness-then-daily-set]]", "[[DEC-0166-tab-roles-home-read-questions-solve]]", "[[DEC-0182-home-not-wait-recommendations]]", "[[DEC-0347-roadmap-entry-home-only-more-practice-group]]", "[[DEC-0327-answer-key-highlight-exam-date-plus-7]]", "[[DEC-0204-profile-drops-info-shown-elsewhere]]", "[[DEC-0352-app-wide-polish-standards]]"]
---

# DEC-0355: 앱 홈은 늘 보이는 구간 3개(첫 구간·오늘의 세트·더 풀기)만 두고, 출제 경향·공부 팁은 문제 탭, 토론은 토론 탭, 학습 현황은 프로필로 보낸다

GitHub #1198. 사용자가 "추천안으로 처리"로 위임.

## 문제 정의 (Context)
홈 구간이 최대 10개(인사, 다음 할 일, 공지, 가답안, 오늘의 세트, 더 풀기, 출제 경향, 추천, 공부 팁, 토론, 광고)라 "내용은 적게" 원칙과 어긋나고 첫 행동이 묻혔다. 같은 기능이 홈과 해당 탭에 이중으로 있었다(출제 경향 = 문제 탭, 토론 = 토론 탭, 공부 팁 = 학습 가이드) (#1198 이슈 본문).

## 결정 (Decision)
- 늘 보이는 구간 3개: 첫 구간(인사·다음에 할 일·준비도) / 오늘의 세트 / 더 풀기(랜덤 풀기·추천 문제·모의고사·합격 로드맵).
- 조건부: 공지 배너, 가답안([[DEC-0327-answer-key-highlight-exam-date-plus-7]]), 맨 아래 광고 1개.
- 홈에서 뺀 구간: 출제 경향·공부 팁 > 문제 탭, 토론 > 토론 탭, 학습 현황 > 프로필.
- 추천 문제는 「더 풀기」의 한 행 + 시트로, 시트를 열 때만 요청한다.
- 화면 연출은 준비도 링 하나(#1198 이슈 본문).
- [[DEC-0191-home-order-readiness-then-daily-set]]의 홈 순서(준비도 > 세트 > 출제 경향 > 추천 > 학습 현황 > 광고 > 공부 팁 > 토론)를 이 결정이 대신한다.

다른 결정과의 관계 (부분 변경이라 supersede 하지 않음):
- [[DEC-0166-tab-roles-home-read-questions-solve]]: "탭마다 역할 하나" 원칙은 그대로다. 그 결정에서 홈에 두었던 출제 경향·오늘의 공부 팁만 문제 탭으로 옮겼다.
- [[DEC-0182-home-not-wait-recommendations]]: 홈 첫 표시가 추천을 기다리지 않는다는 원칙은 그대로다. "추천은 도착 후 맨 아래에 붙임" 부분은 「더 풀기」 행 + 시트(열 때만 요청)로 바뀌었다.
- [[DEC-0347-roadmap-entry-home-only-more-practice-group]]: 「더 풀기」 묶음은 그대로 쓰고 추천 문제 행이 더해졌다.
- [[DEC-0204-profile-drops-info-shown-elsewhere]]: "다른 탭에 이미 있는 정보는 뺀다" 원칙은 그대로다. 학습 현황이 홈에서 빠지므로 그 결정에서 "홈에 있음"을 이유로 프로필에서 뺐던 학습 현황이 프로필로 돌아왔다.

## 검토한 대안 (Alternatives)
논의 기록 없음 (이슈 본문 제안을 추천안으로 그대로 채택).

## 결과 (Consequences)
**긍정**
- 홈 첫 표시 요청 4개 감소, 쓰지 않게 된 홈 전용 위젯·Provider 정리(#1198 리포트).

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
- 앱: `app/lib/presentation/pages/home/home_page.dart`, `widgets/home/` 구간 위젯, 문제 탭(출제 경향·공부 팁), 토론 탭, 프로필(학습 현황), 추천 문제 시트.

## 출처 (References)
- GitHub #1198 리포트: https://github.com/Twin-Fang/passQL/issues/1198#issuecomment-7256438379
- PR #1205, 배포 PR #1209
