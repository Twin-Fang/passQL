# 스토어 자산 (한국어 전용)

| 경로 | 내용 |
|---|---|
| `promo/source/` | 원본 캡처 (`tool/store_shots/capture_store_set.sh`, iPhone 17 Pro 시뮬레이터, 다크·라이트 장면별) |
| `promo/ios-6.9/` `promo/ios-6.5/` `promo/ios-6.3/` `promo/android-phone/` | 홍보 이미지 8장 (1320x2868 · 1284x2778 · 1206x2622 · 2160x3840). App Store 필수 칸은 6.3", 다른 iPhone 크기는 이 이미지를 축소해 씀 |
| `promo/feature-graphic.png` | Play 그래픽 이미지 1024x500 |
| `play-listing-icon-512.png` | Play 등록정보 앱 아이콘 512x512. `brand/generate_brand_assets_for_all_platforms.py` 가 앱 아이콘 원본에서 생성, Play Console 에 직접 올림 (App Store 는 앱 빌드 아이콘을 씀) |
| `descriptions/` | App Store 이름·부제·프로모션·키워드·설명, Play 제목·짧은·전체 설명 (스토어 콘솔에 직접 입력, 원본은 이 폴더). 글자 수: iOS 이름·부제 30, 키워드 100(쉼표 뒤 공백 없이, 이름·부제 단어 반복 안 함), 프로모션 170 · Play 제목 30, 짧은 설명 80 · 전체 설명 4000 |
| `ads.md` | Apple Search Ads(맞춤 제품 페이지)·Google 앱 캠페인 광고 문구 |

생성 (현행, 2026-12 개편 #1268): 문구·크롭·팔레트는 `tool/store_art/campaign_scenes.json` 만 고치고 `python3 -I app/tool/store_art/campaign_render.py [출력 루트]` (레포 루트에서). 규격 4개 x 8장을 `promo/{규격}/NN.png` 로 만든다. 글꼴은 앱 번들 Pretendard Bold (부분 폰트라 새 글자를 쓰면 `python3 -m pytest app/tool/store_art -q` 의 글자 누락 검사가 잡는다).

- 슬라이드 순서: 1 보기 SQL 실행 결과(제출 뒤), 2 최근 출제 경향, 3 랜덤 풀기(크레딧 없이 계속), 4 AI 해설, 5 AI 새 보기, 6 개념 정리, 7 학습 통계, 8 오늘의 세트 순위
- 캡처: `promo/source/` 는 2026-12-03 에 현재 앱(iPhone 17 Pro 시뮬레이터, 가짜 API)으로 다시 찍은 것. 장면 `s1_execute`=1번, `s5_trend`=2번, `s2_choices`=3번, `s4_ai`=4번, `s3_real_mode`=5번, `s7_concept_light`=6번, `s6_stats`=7번, `s8_leader`=8번. 앱 화면이 바뀌면 `capture_store_set.sh` 로 다시 찍고 `campaign_scenes.json` 의 크롭만 맞춘다
- 글자: 흰 보조 문구와 `passQL` 은 멀리서도 읽히게 Pretendard Bold 에 같은 색 테두리를 둘러 더 두껍게 그리고(`TEXT_STROKE_RATIO`·`SUBCOPY_STROKE_RATIO`), 큰 제목은 글자 속이 막히지 않게 테두리를 약하게 준다. 보조 문구는 최대 2줄로 길이를 맞춰 나눈다
- Play 그래픽 이미지 `promo/feature-graphic.png`(1024x500)도 같은 스크립트가 `campaign_scenes.json` 의 `feature_graphic` 설정으로 만든다
- 이전 디자인 생성기 `tool/store_art/render.py`(+ `scenes.json`, HTML 템플릿)는 보관만 하고 쓰지 않는다
- 이전 디자인 생성기 `tool/store_art/render.py`(+ `scenes.json`, HTML 템플릿)는 보관만 하고 쓰지 않는다

- 원본 캡처 다시 찍기: `bash app/tool/store_shots/capture_store_set.sh` (17 Pro 의 passQL 이 캡처용 앱으로 바뀜, `flutter run` 하면 돌아옴)
- 색·글꼴은 앱 디자인 토큰만 쓴다 (`lib/presentation/design/tokens/`). 그라데이션 글자·글로우·빛 번짐 배경 금지
- 그래픽 이미지에 "Get it on Google Play" 배지·가격 문구를 넣지 않는다 (메타데이터 정책)
- 문구와 홍보 이미지에 문제 수(몇 문제 이상 등)를 쓰지 않는다 (사용자에게 문제량을 노출하지 않는 방침, #636)
- 이미지에는 PRO 표시를 넣지 않는다. 결제 스위치를 켜면 프로 전용 기능(SQL 실행·실전 모드·출제 경향 등)이 생기므로 **스위치를 켤 때 설명 문구에 무료·프로 구분을 반드시 추가한다** (#576, #596, App Store 심사 기준 2.3.2)

> 참고(#1268): 새 3번 문구는 PRO 를 언급하지 않는다(하루 200문제 공정 사용 상한이 있어 "무제한"도 쓰지 않음). 8번의 "오늘의 다섯 문제"는 전체 문제량이 아니라 오늘의 세트 크기라 위 "문제 수" 항목과 충돌하지 않는다(DEC-0178, ISS-0388). 앱 코드 기준 오늘의 세트는 "5문제 안팎"이다.
