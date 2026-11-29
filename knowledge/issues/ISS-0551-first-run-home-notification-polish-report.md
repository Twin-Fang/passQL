---
type: completion-report
id: ISS-0551
created: 2026-11-29
topics: [home, notification, auth-member]
status: resolved
resolves: "[[ISS-0551-first-run-home-notification-polish]]"
related: ["[[DEC-0352-app-wide-polish-standards]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1183#issuecomment-7256410211"
---

# ISS-0551 완료 리포트: 공지 상세 열면 읽음, 알림 종류 「시험 일정」, 준비도 안내 행

GitHub #1183 리포트 댓글 기준. PR #1191, 배포 PR #1196.

## 해결 방법
- 공지 상세를 열면 읽음 처리(배너·종 숫자 함께 갱신).
- 준비도 안내를 가장 낮은 지표의 풀이로 가는 행으로, 지표 뜻 시트.
- 알림 종류 이름 「시험 일정」, 빈 알림함 「알림 받기」, 앱 복귀 시 권한 다시 읽기.
- 오늘의 세트 실패와 준비 중 구분 + 다시 불러오기, 첫날 행동 중심 문구.
- 로그인은 로고·한 줄·버튼만, 온보딩 닉네임 대체 값, 점검 화면 안내, 계정 화면 제목 「내 계정」.
- 환영 시트 느낌표·차례 연출, 홈 구간 차례 등장 연출, 공부 팁 제목 아이콘 제거.
- 성능: 알림함 `SliverList.builder`, 오늘의 세트·진행 현황 Provider 하나로 공유.

## 근본 원인 (확정)
읽음 처리가 닫기 버튼에만 있었고, 권한·실패 상태를 다시 읽거나 구분하지 않았다.

## 재발 방지
- 알림 토글 이름은 실제로 묶인 알림 범위(시험 일정 전체)를 말한다.

## 교훈
- 기기 설정을 다녀오는 흐름은 앱 복귀(resume) 때 상태를 다시 읽어야 한다.
