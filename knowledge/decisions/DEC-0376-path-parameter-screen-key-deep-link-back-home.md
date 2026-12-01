---
type: decision
id: DEC-0376
created: 2026-12-01
reviewed: null
topics: [practice]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table]]", "[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table-report]]"]
---

# DEC-0376: 경로 파라미터로 다른 대상을 여는 앱 라우트는 실제 경로 기준 화면 키(`pathParameterScreenKey`)를 붙이고, 링크로 연 문항 상세에 아래 화면이 없으면 뒤로 가기는 홈으로 간다

## 문제 정의 (Context)
go_router 화면 키가 경로 패턴 기준이라 문항 A 위에 링크로 B를 열면 같은 화면으로 재사용돼 A 상태가 남고 보기가 비었다. `go`가 화면 목록을 바꿔 아래 화면이 없어 뒤로 가기도 실패했다(`GoError: nothing to pop`) (GitHub #1256).

## 결정 (Decision)
- 경로 파라미터로 다른 대상을 여는 라우트는 실제 경로를 화면 키로(`pathParameterScreenKey`). 현재 13개: 문항 상세, 커뮤니티 문항 의견, 개념 토픽·학습·관련, 공지 상세, 약관, 기출 정답, 모의고사 안내·학습·풀이·결과·해설. 새 라우트도 같은 규칙.
- 문항 상세는 `PopScope`: 아래 화면 없으면 화면 뒤로 버튼·Android 뒤로 키 모두 홈.
- 푸시 경로(`openPushLink`, 홈 > `push`)도 같은 키.

## 검토한 대안 (Alternatives)
논의 기록 없음.

## 결과 (Consequences)
**긍정**
- 링크·푸시로 같은 종류 화면을 연달아 열어도 대상별 새 상태, 링크로 바로 연 상세에서도 뒤로 가기 동작.

**부정**
- 강제 테스트 없이 규칙으로만 남아 새 라우트에 빠뜨리면 같은 버그 재발(리포트 「주의사항」). 문항 상세 외 라우트의 아래 화면 없는 뒤로 처리는 리포트에 언급 없음.

## 영향 범위 (Scope)
`app/lib/router/path_parameter_screen_key.dart`, `app/lib/router/routes/{practice,community,concept,entry,exam,settings_account}_routes.dart`, `app/lib/presentation/pages/questions/question_detail_page.dart`.

## 출처 (References)
- GitHub #1256 리포트 댓글 「1. 보기가 비고 뒤로 안 됨」·「주의사항」(PR #1257)
