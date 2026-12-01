---
type: issue
id: ISS-0576
created: 2026-12-01
topics: [practice, design-system]
symptoms: ["링크로 문항 연달아 열면 보기가 빔", "뒤로 가기 안 됨", "GoError: nothing to pop", "passql://x/questions", "문항 상세 겹쳐 열기 상태 섞임", _isChoicesInitialized, "5열 결과 표 마지막 열 잘림", "가로 스크롤 표시 없음", "직접 실행해보기 지문 DML 누락 의심", go_router, pageKey]
root_cause: "go_router 화면 키가 실제 주소가 아니라 경로 패턴이라 문항 A 위에 링크로 B를 열면 같은 화면으로 취급돼 A의 상태(_isChoicesInitialized=true)가 남아 보기 준비를 건너뛰었고, go 가 화면 목록을 통째로 바꿔 아래 화면이 없었다. 결과 표는 칸 여백 12pt 고정으로 5열이 넘쳤다"
status: resolved
resolution: "[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table-report]]"
related: ["[[ISS-0576-deep-link-stacked-detail-empty-choices-wide-table-report]]", "[[DEC-0376-path-parameter-screen-key-deep-link-back-home]]", "[[DEC-0377-result-table-shrink-padding-then-edge-fade]]", "[[ISS-0342-choice-card-layout-jump-table-font]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1256"
---

# ISS-0576: 링크로 문항을 연달아 열면 보기가 비고 뒤로 안 됨, 넓은 결과 표 잘림, 직접 실행해보기에 지문 DML 누락(의심)

GitHub #1256. iOS 시뮬레이터 검수(운영 서버, main 3708f26d, 2026-12-01).

## 증상
1. `passql://x/questions/<A>`로 연 위에 `passql://x/questions/<B>`를 열면 보기 영역이 빔(로딩·오류 표시 없음), 뒤로 버튼도 안 먹힘. 앱 재시작 후 열면 정상.
2. 5열 결과 표 보기 카드에서 마지막 열이 잘리고 가로로 넘길 수 있다는 표시 없음.
3. DML 뒤 SELECT 결과를 묻는 문항(01860f99)의 직접 실행해보기 정답 SQL에 SELECT만 있어 결과가 다를 수 있다는 의심.

## 재현 조건
iPhone 18 Pro 시뮬레이터(iOS 27). 링크 연속 열기(0533d3a5 > 1ca7a428), 5열 결과 표 문항, 01860f99 채점 후 직접 실행해보기.

## 근본 원인
1 앱 안 링크는 go_router `go` 처리(`information_provider.dart:236`), 화면 키 = 경로 패턴(`match.dart:231`) > 같은 화면 재사용, `question_detail_page.dart:173-178`에서 보기 준비 생략. `go`가 스택 교체 > 아래 화면 없음. 2 `result_rows_table.dart` 칸 좌우 여백 12pt 고정. 3 실제로는 누락 아님(완료 리포트 참조).
