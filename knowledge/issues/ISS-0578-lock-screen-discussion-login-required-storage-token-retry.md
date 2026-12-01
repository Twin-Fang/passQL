---
type: issue
id: ISS-0578
created: 2026-12-01
topics: [auth-member, practice, community]
symptoms: ["잠금화면 의견 보기 로그인이 필요합니다", "로그인 상태인데 401", "UNAUTHORIZED 로그인이 필요합니다", "401 두 번 연속 reissue 없음", "저장소 토큰 재시도 401", "앱을 오래 두었다 돌아오면 인증 오류", auth_interceptor, _refreshOnce, "다른 엔진 토큰 회전"]
root_cause: "앱·잠금화면 엔진이 메모리 토큰을 따로 들고 보안 저장소만 공유한다. 401 때 저장소 토큰이 다르면 저장소 토큰으로 재시도하는데, 그 재시도에 재시도 표시가 붙어 저장소 토큰마저 만료돼 401 이 나면 재발급 없이 실패했다"
status: resolved
resolution: "[[ISS-0578-lock-screen-discussion-login-required-storage-token-retry-report]]"
related: ["[[ISS-0578-lock-screen-discussion-login-required-storage-token-retry-report]]", "[[ISS-0518-lock-screen-engine-stale-refresh-token-reuse]]", "[[ISS-0468-web-audit-cross-tab-reissue-logout-report]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1262"
---

# ISS-0578: 잠금화면에서 의견(토론)을 열면 「로그인이 필요합니다」 오류

GitHub #1262. 사용자 실기기 제보.

## 증상
로그인된 상태에서 잠금화면 문제를 푼 뒤 의견 보기를 누르면 의견 목록 자리에 서버 문구 「로그인이 필요합니다」(`ErrorCode.UNAUTHORIZED`)가 뜸.

## 재현 조건
잠금화면이 토큰을 재발급(회전)해 저장 > 앱은 옛 토큰을 든 채 백그라운드 > 약 1시간 뒤 저장소 토큰도 만료된 상태에서 앱 화면(의견)을 엶.

## 근본 원인
- 낡은 토큰 401 > 「다른 엔진이 갱신함」으로 보고 저장소 토큰 재시도 > 재시도 표시 때문에 두 번째 401 에서 재발급하지 않고 실패.
- 근거: 운영 로그(12-01 12:56:53) 의견 목록·문제 상세·알림 수·등급 4건 401 > 0.05초 뒤 같은 4건 다시 401, 사이에 `/auth/reissue` 없음.
- 기각 가설: 차가운 시작 때 세션 복원 전 요청(`main.dart` 가 복원 대기), 인증 없는 클라이언트 사용(의견 API 는 인증 Dio).
