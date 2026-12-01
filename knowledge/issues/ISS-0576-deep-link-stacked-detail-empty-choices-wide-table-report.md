---
type: completion-report
id: ISS-0576
created: 2026-12-01
topics: [practice, design-system]
status: resolved
resolves: "[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table]]"
related: ["[[DEC-0376-path-parameter-screen-key-deep-link-back-home]]", "[[DEC-0377-result-table-shrink-padding-then-edge-fade]]", "[[ISS-0342-choice-card-layout-jump-table-font-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1256#issuecomment-7297555075"
---

# ISS-0576 완료 리포트: 경로 파라미터 라우트 13개에 실제 경로 화면 키, 링크로 연 문항 상세 뒤로는 홈, 결과 표 여백 축소 + 가장자리 페이드, DML 은 변경 없음

GitHub #1256 리포트 댓글 기준. PR #1257, 8차 배포 PR #1258.

## 해결 방법
- **화면 키**: `app/lib/router/path_parameter_screen_key.dart`(신규) `pathParameterScreenKey` — 경로 파라미터로 다른 대상을 여는 라우트 13개(문항 상세, 커뮤니티 문항 의견, 개념 토픽·학습·관련, 공지 상세, 약관, 기출 정답, 모의고사 안내·학습·풀이·결과·해설)에 적용. `routes/practice_routes.dart`·`community_routes.dart`·`concept_routes.dart`·`entry_routes.dart`·`exam_routes.dart`·`settings_account_routes.dart` — [[DEC-0376-path-parameter-screen-key-deep-link-back-home]].
- **뒤로**: `question_detail_page.dart`를 `PopScope`로 감싸 아래 화면이 없으면 화면 뒤로 버튼·Android 뒤로 키 모두 홈.
- **푸시**: `openPushLink`는 홈 > `push`라 원래 문제 없었으나 같은 키 적용.
- **결과 표**: `result_rows_table.dart` 넘치면 칸 여백 12 > 최소 8pt, 그래도 넘치면 `horizontal_fading_scroll.dart`(신규) 가장자리 페이드 — [[DEC-0377-result-table-shrink-padding-then-edge-fade]].
- **지문 DML**: 변경 없음. 샌드박스가 `schema_ddl`·`schema_sample_data` 전체 실행 뒤 사용자 SQL 실행(`SandboxExecutor.java:30-37, 49-55`, `CachedSandboxExecutor.java:113-125`), 01860f99는 샘플 데이터 끝에 지문 DELETE·UPDATE 포함 > SELECT만으로 지문 결과(20:1, 40:2)와 같음.

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- `flutter analyze` 이슈 없음, `flutter test` 199개 통과.
- 결과 표 라이트·다크 전후 캡처(리포트). 배포 후 Spring 컨테이너 healthy, ERROR 없음.

## 재발 방지
- 경로 파라미터로 다른 대상을 여는 라우트를 새로 만들면 `pathParameterScreenKey`를 꼭 붙인다.
- 링크로 바로 열리는 상세는 아래 화면이 없을 수 있음 > 화면 버튼·Android 뒤로 키 둘 다 `PopScope` 경로.
- 결과 표 오른쪽 빈 폭(채점 아이콘 자리, #554)은 줄이지 않는다.

## 교훈
같은 라우트 위에 다른 파라미터로 열었더니 이전 상태가 남으면 go_router 화면 키(경로 패턴 기준)부터 의심.
