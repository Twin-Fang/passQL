---
type: issue
id: ISS-0579
created: 2026-12-03
topics: [practice]
symptoms: ["잠금화면 문제가 너무 어려움", "잠금화면 난이도 선택", "maxDifficulty", "문제 난이도 쉬움만 보통까지 전체", "lockscreen 후보 난이도 필터"]
root_cause: "잠금화면 문제 후보가 난이도 구분 없이 뽑혀 어려운 문제가 순간 풀이에 섞였고, 사용자가 상한을 고를 방법이 없었다"
status: open
resolution: null
related: ["[[DEC-0378-lock-screen-battery-step-opens-app-battery-screen]]", "[[DEC-0314-lock-screen-free-reason-pro-detail-continue]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1269"
---

# ISS-0579: 잠금화면 문제 난이도 선택 (쉬움만 · 보통까지 · 전체)

GitHub #1269. 구현 완료, 배포와 실기기 확인이 남아 열린 상태.

## 한 일과 이유
- 서버 `GET /questions/lockscreen`에 선택 파라미터 `maxDifficulty`(1~5, 기본 5, 범위 밖은 보정). 후보 조회는 `q.difficulty <= :maxDifficulty`. 파라미터가 없으면 기존과 같아 구버전 앱은 영향 없음.
- 앱 설정 타일 「문제 난이도」: 쉬움만(2) / 보통까지(3) / 전체(5), 기본 보통까지(3). 저장은 네이티브 prefs(`LockScreenPreferences`)라 잠금화면 엔진이 바로 읽는다. 저장값이 없는 업데이트 기기도 보통까지로 시작.
- 기본값을 전체가 아닌 보통까지로 둔 이유: 잠금화면은 짧은 순간 풀이라 어려운 문제가 맞지 않는다. 다른 안과 비교한 논의 기록 없음.
- 계약 단일 원본 `api-contract/openapi.json`과 웹 타입을 같은 커밋에 갱신.

## 주의
- 조건에 맞는 문제가 없으면 서버는 204. 앱은 기존 204 처리를 그대로 탄다.
- JPQL 난이도 조건은 실제 DB로 실행하지 못했고(단위 테스트만), 실기기 확인도 남음.

## 남은 것
- 서버 배포 후 실기기: 요청에 `maxDifficulty=2`가 실리는지, 쉬움만에서 난이도 1~2만 나오는지, 전체에서 4~5도 나오는지.
