---
type: completion-report
id: ISS-0578
created: 2026-12-01
topics: [auth-member, practice, community]
status: resolved
resolves: "[[ISS-0578-lock-screen-discussion-login-required-storage-token-retry]]"
related: ["[[ISS-0518-lock-screen-engine-stale-refresh-token-reuse-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1262#issuecomment-7300502580"
---

# ISS-0578 완료 리포트: 저장소 토큰 재시도가 401 이면 단일 재발급 후 한 번 더 재시도

GitHub #1262 리포트 댓글 기준. PR #1263, v1.157.5 배포(Android·iOS·서버·AI·웹 성공).

## 해결 방법
- `app/lib/core/auth/auth_interceptor.dart`: 저장소 토큰 재시도가 401 이면 기존 단일 재발급 `_refreshOnce`(저장소의 최신 refreshToken 사용 > 옛 토큰 재사용으로 세션 폐기 안 됨, [[ISS-0518-lock-screen-engine-stale-refresh-token-reuse]])로 이어 한 번 더 재시도. 재전송은 `_retryWith` 하나로.
- `app/test/core/auth/auth_interceptor_shared_storage_test.dart`: #1262 경우 1건 추가.

## 영향 범위
모든 인증 요청이 같은 401 처리를 지남 > 잠금화면에서 여는 경로 전부(토론, PRO 구매, 광고 보고 +5)와 앱을 오래 두었다 돌아올 때 함께 해결.

## 검증
- 추가 테스트: 수정 전 실패 > 수정 후 통과(r2 로 한 번만 재발급, 세션 유지, 저장소에 r3).
- `flutter analyze` 무이슈, `flutter test` 200개 통과. 화면 변화 없음.

## 남은 것
- 실기기: 앱을 1시간 넘게 둔 뒤 잠금화면 > 의견 보기 > 정상, 서버 로그에 401 다음 `/auth/reissue` 200.
- 버그 후보(미수정): 다른 쪽이 저장소 세션을 지운 상태의 401 은 세션 만료를 알리지 않아 같은 오류만 뜰 수 있음(`_doRefresh` `session == null` 분기).

## 교훈
여러 엔진이 저장소를 공유하는 토큰 재시도에서 「재시도 표시」로 재발급까지 막으면, 저장소 값도 만료된 경우를 놓친다. 재시도 경로마다 401 의 다음 단계를 정해 둔다.
