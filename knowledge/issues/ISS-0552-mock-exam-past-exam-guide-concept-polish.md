---
type: issue
id: ISS-0552
created: 2026-11-29
topics: [practice, concept-learning]
symptoms: ["무료 모의고사 결과 할 일 없음", "nextStep 비어 있음", "체험 뒤 학습 모드 진입 불가", canStudy, "최신 기출 두 번째 탭에 숨음", "기출 가답안 화면 무한 push", "해설 틀린 문항 필터 버튼 사라짐", "학습 모드 다 풀어도 아직 안 풀었어요", "개념 단원 끝 다음 행동 없음", "시험 안내 강조 상자 4개", "학습 가이드 무지개 아이콘"]
root_cause: "서버가 무료 응답의 nextStep 을 비웠고, 앱은 canStudy·학습 진도·이전 화면 판정을 반영하지 않아 막다른 길과 화면 중복 push 가 생겼다"
status: resolved
resolution: "[[ISS-0552-mock-exam-past-exam-guide-concept-polish-report]]"
related: ["[[ISS-0552-mock-exam-past-exam-guide-concept-polish-report]]", "[[DEC-0352-app-wide-polish-standards]]", "[[ISS-0556-mock-exam-wrong-review-action]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1184"
---

# ISS-0552: 모의고사, 기출, 학습 가이드, 개념 흐름 다듬기

GitHub #1184 (앱·서버). 앱 전체 점검(2026-11-29) 모의고사·기출·학습 가이드·개념 영역.

## 증상
- 무료 회원 모의고사 결과에 할 수 있는 일이 없음(서버가 무료 응답 `nextStep`을 비움).
- 무료 체험 1회 뒤 그 회차 학습 모드로 들어갈 길이 없음(`canStudy=true`인데 버튼 없음).
- 무료로 풀 수 있는 최신 기출이 모의고사 화면 두 번째 탭에 숨어 있음.
- 기출 탭 ↔ 가답안 화면이 서로를 계속 새로 열고, 이름이 세 가지.
- 해설 전부 맞힘 + 틀린 문항 필터 시 전환 버튼 사라짐, 제목 번호 어긋남, 틀린 문항에서 공부로 잇는 링크 없음.
- 학습 모드로 다 풀어도 회차가 「아직 안 풀었어요」, 로드맵 진행 지연, 개념 단원 끝 다음 행동 없음.
- 시험 안내 강조 상자 최대 4개, 학습 가이드 무지개 아이콘 타일.

## 재현 조건
무료 계정으로 모의고사 응시 > 결과, 기출 ↔ 가답안 왕복, 해설 틀린 문항 필터.

## 조사 기록
- 2026-11-29: 작업 중 모의고사 처방 「오답 노트에서 다시 풀기」가 빈 목록을 여는 문제를 발견해 #1197로 분리([[ISS-0556-mock-exam-wrong-review-action]]).

## 근본 원인
무료 응답 nextStep 누락과 앱의 상태(학습 가능·진도·이전 화면) 미반영.
