---
type: completion-report
id: ISS-0554
created: 2026-11-29
topics: [ops-infra, design-system]
status: resolved
resolves: "[[ISS-0554-app-web-performance-launch-font-split]]"
related: ["[[DEC-0358-app-start-cached-app-config]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1186#issuecomment-7256418928"
---

# ISS-0554 완료 리포트: 저장된 앱 설정으로 즉시 시작, 웹 JS 708kB > 452kB, Pretendard 10.76MB > 3.39MB

GitHub #1186 리포트 댓글 기준. PR #1193, 배포 PR #1196.

## 해결 방법
- 앱 시작: 마지막 앱 설정을 기기에 저장해 즉시 판정, 새 설정은 뒤에서 받아 차단 필요 시 다시 이동(첫 실행만 기존 최대 4초) — [[DEC-0358-app-start-cached-app-config]].
- 웹: 로그인 Firebase 지연 로드, 약관 모달 lazy > 첫 로딩 JS 708kB > 452kB (gzip 222kB > 146kB).
- Pretendard 부분 글꼴 10.76MB > 3.39MB(`app/tool/subset_korean_font.py`, D2Coding 과 같은 2,350자).
- `app_router.dart` 605줄 > `routes/` 8개 파일 + 조립 78줄, 보상 연출 part 파일 분리.
- 지문 파싱·코드 블록 정규식 캐시.

## 근본 원인 (확정)
시작 경로의 서버 대기, 웹 정적 import, 전체 글꼴 포함.

## 재발 방지
- 새 route 는 기능별 `routes/` 파일에 추가한다.

## 교훈
- 저장된 판정으로 강제 업데이트 화면을 띄우면 버튼 정보가 늦게 오는 후속 문제가 있었다(#1201에서 저장된 판정을 즉시 사용하도록 정리).
- 글꼴을 줄인 뒤에는 굵기 4종·기호·지문 렌더를 캡처로 확인한다.
