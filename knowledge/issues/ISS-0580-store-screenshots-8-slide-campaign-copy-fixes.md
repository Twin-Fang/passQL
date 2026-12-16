---
type: issue
id: ISS-0580
created: 2026-12-03
topics: [store-release]
symptoms: ["스토어 스크린샷 8장 개편", "슬라이드 3 무제한 문구", "실전 모드 문구 불일치", "campaign_render", "campaign_scenes", "feature-graphic", "s2_choices", "Pretendard Bold 스토어 이미지"]
root_cause: "기존 스토어 이미지 카피 일부가 앱 실제 동작(PRO 하루 200문제 공정 사용 상한, 실전 모드 = 90분 모의고사, 제출 후 실행)과 맞지 않았다"
status: open
resolution: null
related: ["[[DEC-0379-store-screenshot-copy-match-app-behavior]]", "[[ISS-0548-store-promo-recapture-new-ui]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1268"
---

# ISS-0580: App Store·Google Play 스크린샷 8장 개편 (게시 순서·카피·이미지 시안)

GitHub #1268 (원본: 이슈 본문, 구현 보고서 댓글 https://github.com/Twin-Fang/passQL/issues/1268#issuecomment-7350427352).

> 상태: 이 노트는 #1268 작업 PR과 같은 PR로 들어간다. 이슈는 스토어 콘솔 업로드 전이라 열려 있다(완료 리포트 없음).

## 내용
- 새 8장 세트(네이비·코발트·라임)와 Play 피처 그래픽. 생성기 `app/tool/store_art/campaign_render.py` + `campaign_scenes.json` + 테스트 7개, README 갱신.
- 캡처 도구 수정(`app/tool/store_shots/main_shots.dart`, `capture_store_set.sh`): 제출 후 실행 장면, 오답 해설 영역 장면, 날짜 `DateTime.now()`, 시뮬레이터를 이름 또는 `STORE_SHOT_DEVICE`로 선택. 슬라이드 3용 새 장면 `s2_choices`.
- 원본 캡처(2026-12-03, iPhone 17 Pro 시뮬레이터) > 렌더 4개 크기(`ios-6.9`, `ios-6.5`, `ios-6.3`, `android-phone`) x 8장 + `promo/feature-graphic.png`.
- 글자: 앱 번들 Pretendard Bold + 같은 색 외곽선. 미리보기 스크립트의 Noto Sans CJK Bold는 쓰지 않는다(저장소 규칙: 앱 폰트만). 제목 외곽선은 얇게 해 글자 속 빈 공간이 메워지지 않게 함.

## 카피 교체 이유
[[DEC-0379-store-screenshot-copy-match-app-behavior]] 참고.

## 검증
테스트 7개 통과, PIL로 37개 파일 크기 확인, 모든 이미지 육안 확인.

## 미완료·열린 결정
- 스토어 콘솔 업로드(Play, App Store 별도), 실제 스토어 노출 확인.
- Play 피처 그래픽 크롭에 오류 상태 프레임이 보임(캡처 설계상).
- `promo/source`의 s3_real_mode는 AI가 새 보기를 생성하는 로딩 스피너를 의도적으로 보여 줌.

## 주의
카피는 `campaign_scenes.json`에서 고치고 다시 렌더한다. 이미지를 직접 편집하지 않는다.
