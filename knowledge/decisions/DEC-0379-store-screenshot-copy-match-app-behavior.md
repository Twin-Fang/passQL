---
type: decision
id: DEC-0379
created: 2026-12-03
reviewed: null
topics: [store-release]
status: active
supersedes: null
superseded_by: null
related: ["[[ISS-0580-store-screenshots-8-slide-campaign-copy-fixes]]"]
---

# DEC-0379: 스토어 스크린샷 카피는 앱 실제 동작과 일치하는 문구만 쓴다 (슬라이드 1·3·5 교체)

## 문제 정의 (Context)
8장 개편 중 점검에서 기존 카피 3건이 앱과 맞지 않았다(GitHub #1268). 소유자 확인 없이 구현 쪽에서 교체했다.

## 결정 (Decision)
- 슬라이드 3: 「무제한」 표현 삭제. PRO에도 하루 200문제 공정 사용 상한이 있어 사실과 다르고, README가 이미지의 PRO 표기를 금지한다.
- 슬라이드 5: 「쿼리를 작성하세요」 삭제. 앱의 실전 모드는 90분 모의고사라 맞지 않는다.
- 슬라이드 1: 보조 카피에 실행이 제출 후에 일어난다고 명시.

## 검토한 대안 (Alternatives)
논의 기록 없음 (문구별 대안 목록은 원본에 없음).

## 결과 (Consequences)
- 스토어 문구가 앱 동작과 일치한다.
- 소유자 확인 없이 정한 선택이라 업로드 전 소유자 검토가 열려 있다(#1268 열린 상태).

## 영향 범위 (Scope)
`app/tool/store_art/campaign_scenes.json`, 렌더된 스크린샷 32장, `app/docs/store/promo/`.

## 출처 (References)
- GitHub #1268 구현 보고서 댓글
