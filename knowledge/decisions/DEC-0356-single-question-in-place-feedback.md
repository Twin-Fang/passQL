---
type: decision
id: DEC-0356
created: 2026-11-29
reviewed: null
topics: [practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0558-single-question-in-place-feedback]]", "[[ISS-0558-single-question-in-place-feedback-report]]", "[[ISS-0550-practice-flow-submit-stuck-next-action]]", "[[DEC-0147-keep-explanation-sheet-while-solving]]", "[[DEC-0154-close-explanation-sheet-on-next]]", "[[DEC-0352-app-wide-polish-standards]]"]
---

# DEC-0356: 단일 문제도 제출 뒤 「채점 결과」 화면으로 넘어가지 않고 그 자리에서 하단 피드백 바 + 해설 시트로 보여 준다

GitHub #1199 (#1182 에서 미룬 항목). 사용자가 "추천안으로 진행"으로 위임.

## 문제 정의 (Context)
같은 「제출」인데 묶음(챕터) 풀이는 하단 바로 피드백하고, 단일 문제는 「채점 결과」 화면으로 넘어가 감각이 달랐다 (2026-11-29 점검, #1199 이슈 본문).

## 결정 (Decision)
- 단일 문제 제출 뒤 화면을 넘기지 않고 챕터 풀이와 같은 하단 피드백 바 + 해설 시트(닫기 / 다음 문제 풀기)를 쓴다.
- 실행 결과 비교는 본문에, 유사 문제는 본문 맨 아래에 둔다(#1199 리포트). 이슈 본문은 "실행 결과 비교는 시트 안으로"를 제안했으나 구현은 본문에 두었다 — 바꾼 이유 논의 기록 없음.
- 새 풀이 화면도 제출 피드백은 하단 바 + 해설 시트를 쓴다(ISS-0558 리포트 재발 방지).

## 검토한 대안 (Alternatives)
- 단일 문제만 「채점 결과」 화면 유지: 감각 불일치로 버렸다(이슈 본문). 그 밖의 논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 풀이 종류와 상관없이 제출 뒤 같은 자리에서 정답·해설·다음 문제로 이어진다.

**부정**
- 논의 기록 없음.

## 영향 범위 (Scope)
- 앱: `app/lib/presentation/pages/questions/question_detail_page.dart`, `app/lib/presentation/widgets/chapter/chapter_feedback_bar.dart`, 해설 시트.

## 출처 (References)
- GitHub #1199 리포트: https://github.com/Twin-Fang/passQL/issues/1199#issuecomment-7256440531
- PR #1206, 배포 PR #1209
