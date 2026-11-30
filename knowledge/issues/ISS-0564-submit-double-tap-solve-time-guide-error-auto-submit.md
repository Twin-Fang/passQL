---
type: issue
id: ISS-0564
created: 2026-11-30
topics: [practice, progress-stats]
symptoms: ["제출 연타", "두 번 제출", "크레딧 2개", "풀이 시간 부풀림", "문제당 평균 시간", "시험 안내 무한 로딩", "valueOrNull", "자동 제출 실패", "_isAutoSubmitStarted", "다시 제출 토스트"]
root_cause: "문제 풀이 submit()이 제출 중 여부를 함수 안에서 보지 않았고, 챕터 풀이 시간 기준점이 목록 수신·다음 문제 이동 시점이었으며, 시험 안내는 회차 목록 실패를 로딩으로 삼켰고, 자동 제출 실패 뒤 시작 플래그가 켜진 채 남았다"
status: resolved
resolution: "[[ISS-0564-submit-double-tap-solve-time-guide-error-auto-submit-report]]"
related: ["[[ISS-0564-submit-double-tap-solve-time-guide-error-auto-submit-report]]", "[[DEC-0359-auto-submit-failure-manual-retry-only]]", "[[ISS-0550-practice-flow-submit-stuck-next-action]]", "[[DEC-0264-mock-exam-fixed-rounds-server-judged]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1221"
---

# ISS-0564: 풀이 제출 연타, 풀이 시간 측정, 모의고사 안내 목록 오류, 자동 제출 재시도

GitHub #1221. 2026-11-29 앱 전체 점검의 「확인하지 못한 의심」을 2026-11-30 코드로 재확인한 4건 (앱, iOS·Android 공통).

## 증상
1. 문제 상세에서 「제출」을 빠르게 두 번 누르면 두 번 제출(크레딧 2개)될 수 있음. 버튼 비활성에만 기댐.
2. 챕터 결과의 문제당 평균·통계 시간대가 부풀려짐. 상세 로딩과 AI 보기 생성(SSE) 대기까지 풀이 시간에 들어감.
3. 오프라인에서 모의고사 시험 안내 화면이 로딩만 계속, 다시 시도 없음.
4. 모의고사 시간 종료 자동 제출이 실패하고 토스트 「다시 제출」을 놓치면 다시 제출할 길이 안 보임.

## 재현 조건
빠른 연타 / 느린 네트워크에서 AI 보기 생성 후 풀이 / 오프라인 시험 안내 진입 / 시간 종료 순간 네트워크 끊김.

## 근본 원인
- `app/lib/presentation/providers/question_providers.dart > submit()`: 보기 미선택만 막고 `isSubmitting` 미확인. 개념 풀이·모의고사는 함수 안에서 막고 있었음.
- `chapter_providers.dart`: 시간 기준점이 목록 수신·다음 문제 이동 시점.
- `mock_exam_guide_page.dart`: 회차 목록을 `valueOrNull`로 읽어 오류 상태가 로딩으로 보임.
- `mock_exam_solving_page.dart`: 자동 제출 실패 후 `_isAutoSubmitStarted`가 계속 켜짐.
