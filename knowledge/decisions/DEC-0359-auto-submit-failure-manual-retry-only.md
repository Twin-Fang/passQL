---
type: decision
id: DEC-0359
created: 2026-11-30
reviewed: null
topics: [practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0564-submit-double-tap-solve-time-guide-error-auto-submit]]", "[[ISS-0564-submit-double-tap-solve-time-guide-error-auto-submit-report]]", "[[DEC-0264-mock-exam-fixed-rounds-server-judged]]"]
---

# DEC-0359: 모의고사 시간 종료 자동 제출이 실패하면 자동 재시도하지 않고, 안내 줄과 「제출」 주 버튼으로 사람이 다시 제출한다

## 문제 정의 (Context)
시간 종료 자동 제출이 실패하면 시작 플래그가 켜진 채 남아, 토스트의 「다시 제출」을 놓치면 다시 제출할 방법이 보이지 않았다 (GitHub #1221 4번). 이슈 본문은 「자동 재시도 또는 제출 버튼 상태 안내」 중 하나를 요구했다.

## 결정 (Decision)
- 실패하면 자동 제출 플래그를 풀고, 실패 플래그로 자동 재시도는 막는다(무한 반복 방지).
- 하단 바 위에 실패 안내 줄을 남기고, 어느 문항에서든 주 버튼을 「제출」로 바꾼다.

## 검토한 대안 (Alternatives)
- 자동 재시도: 네트워크가 나쁠 때 같은 요청이 계속 나가므로 고르지 않음 (리포트 「왜 이렇게 했나」).

## 결과 (Consequences)
**긍정**
- 나쁜 네트워크에서 반복 요청 없음. 사람이 누르는 제출 하나로 정리.

**부정**
- 사용자가 직접 「제출」을 눌러야 함. 그 밖의 비용은 논의 기록 없음.

## 영향 범위 (Scope)
`app/lib/presentation/pages/mock_exam/mock_exam_solving_page.dart`(자동 제출 플래그·안내 줄·주 버튼). 문항 목록 시트의 「제출」은 기존대로 확인 창을 거친다.

## 출처 (References)
- GitHub #1221 이슈 본문, 리포트 댓글(PR #1226)
