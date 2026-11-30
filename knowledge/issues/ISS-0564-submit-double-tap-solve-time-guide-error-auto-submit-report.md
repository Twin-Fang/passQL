---
type: completion-report
id: ISS-0564
created: 2026-11-30
topics: [practice, progress-stats]
status: resolved
resolves: "[[ISS-0564-submit-double-tap-solve-time-guide-error-auto-submit]]"
related: ["[[DEC-0359-auto-submit-failure-manual-retry-only]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1221#issuecomment-7270903071"
---

# ISS-0564 완료 리포트: submit 안 중복 차단, 보기 준비 시점부터 시간 측정, 안내 오류 화면, 자동 제출 실패 후 수동 제출

GitHub #1221 리포트 댓글 기준. PR #1226.

## 해결 방법
1. `submit()` 맨 앞에서 제출 중이면 반환. 문제 상세·챕터가 같은 함수라 한 곳 수정. 개념 풀이·모의고사와 같은 방식.
2. `ChapterNotifier.markQuestionReady()`: 보기(`activeChoices`)가 처음 채워진 시각부터 측정. 같은 문제에서 보기 방식을 바꿔도 다시 재지 않음.
3. 시험 안내 회차 목록 실패 > `PassqlStatusView.error` + 다시 시도(`loadFailureMessageOf`).
4. 자동 제출 실패 > 자동 제출 플래그 해제, 실패 플래그로 자동 재시도 차단. 하단 바 위 안내 줄 + 어느 문항에서든 주 버튼 「제출」 — [[DEC-0359-auto-submit-failure-manual-retry-only]].

## 근본 원인 (확정)
이슈 노트 「근본 원인」과 같음.

## 재발 방지
- 중복 요청 차단은 버튼 비활성이 아니라 함수 안에서(한 프레임 안 두 번 탭은 버튼으로 못 막음).

## 검증
- `flutter analyze` 무이슈, `flutter test` 199개 통과(머지 후 main 동일). 3·4번 수정 전후 캡처(라이트·다크). 1·2번은 화면 변화 없음.

## 주의
- 문항 목록 시트의 「제출」은 자동 제출 실패 뒤에도 확인 창을 거침(동작 문제 없음).

## 교훈
제출·결제처럼 크레딧이 걸린 호출은 함수 입구에서 진행 중 여부부터 확인.
