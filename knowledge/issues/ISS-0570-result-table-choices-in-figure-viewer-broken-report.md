---
type: completion-report
id: ISS-0570
created: 2026-11-30
topics: [question-bank, practice]
status: resolved
resolves: "[[ISS-0570-result-table-choices-in-figure-viewer-broken]]"
related: ["[[DEC-0368-result-table-choices-json-rows-not-figure]]", "[[DEC-0338-app-figure-white-paper-tap-to-zoom]]", "[[ISS-0571-question-data-audit-registration-checks-report]]", "[[LSN-0008-import-update-breaks-round-choice-set]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1234#issuecomment-7278501013"
---

# ISS-0570 완료 리포트: 결과 표 그림형 13문항을 보기 본문 결과 행 JSON으로 전환, 크게 보기 화면 전체 레이아웃

GitHub #1234 리포트 댓글 기준. 앱은 PR #1235, 문항은 운영 데이터. 배포 PR #1240(웹·AI·Spring·Android·iOS).

## 해결 방법
- **앱** `app/lib/presentation/widgets/question/question_figure.dart`: `SizedBox.expand`로 화면 전체, 안전 영역 > 닫기 줄 > 그림 영역(`Expanded`). 닫기와 그림이 다른 줄. 핀치 확대(최대 5배) 유지.
- **운영 데이터**(코드 변경 없음, 백업 후 원문 정확히 일치하는 행만): 결과 표 그림형 13문항(12개 + `dfb422e4`) 보기 52개를 결과 행 JSON 배열로, 지문 「그림의 결과 표 ①~④ 가운데 …」 > 「실행 결과로 옳은 것은?」, 보기만 그린 그림 제거, 정답 키 불변 — [[DEC-0368-result-table-choices-json-rows-not-figure]].
- 같은 형식 18문항은 #1236([[ISS-0571-question-data-audit-registration-checks]])에서 표로 전환·반영(배포 댓글).

## 근본 원인 (확정)
이슈 노트 참조.

## 검증
- 13문항 모두 샘플 데이터로 정답 결과를 직접 계산해 정답 키 일치 확인.
- 전후 캡처(결과 표 문항, 크게 보기) 라이트.

## 재발 방지
- 크게 보기에서 `SizedBox.expand`를 빼거나 위치 없는 자식이 버튼뿐인 `Stack`으로 되돌리면 재발.
- 같은 형식 비활성 보기 세트는 옛 형식으로 남음 — 다시 켜지 않는다.
- `03a1307f`(관계선 그림)은 표로 바꿀 수 없어 유지.

## 교훈
보기 내용은 보기 카드 안에. 보기 순서를 섞는 화면에서 번호 이름표로 그림을 가리키면 번호가 어긋난다.
