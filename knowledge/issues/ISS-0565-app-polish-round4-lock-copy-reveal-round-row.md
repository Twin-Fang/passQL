---
type: issue
id: ISS-0565
created: 2026-11-30
topics: [design-system, concept-learning, billing]
symptoms: ["PRO 분석 잠금 문구 모의고사 추이 빠짐", "목록 등장 연출", "설정 화면 연출", "ScrollReveal 블록마다", "개념 본문 연출 겹침", "축하 화면 Reveal 5개", "마지막 N점 합격 중복", "최고 N점 합격", "권유형 문구", "풀어 봐요"]
root_cause: "1~3차 다듬기(#1181~#1211) 뒤에도 공통 기준(화면당 연출 1개, 목록·설정·본문은 바로 그림, 권유 문구 금지)에 어긋난 화면과 잠금 문구 누락이 남았다"
status: resolved
resolution: "[[ISS-0565-app-polish-round4-lock-copy-reveal-round-row-report]]"
related: ["[[ISS-0565-app-polish-round4-lock-copy-reveal-round-row-report]]", "[[DEC-0352-app-wide-polish-standards]]", "[[ISS-0563-app-polish-final-async-callout-badge-docs]]", "[[DEC-0136-motion-via-tokens-only]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1222"
---

# ISS-0565: 앱 다듬기 4차 (잠금 문구, 목록 연출, 회차 행 정리)

GitHub #1222. 2026-11-29 앱 전체 점검 후속 4차.

## 증상
- PRO 분석 잠금 문구(`widgets/pro/locked_preview_samples.dart`)에 모의고사 추이가 빠져 무료 회원은 그 기능을 알 수 없음.
- 목록·설정(설정, 프로필, 개념 첫 화면, 개념 토픽, 토픽 목록 행마다, 최신 경향 탭)에 등장 연출.
- 개념 본문은 블록마다 `PassqlScrollReveal` + 안쪽 카드(용어, 단계, 반박, 요약, 암기)에도 연출이 겹침. 첫 문제 축하 화면에 Reveal 5개.
- 모의고사 회차 행 둘째 줄 「마지막 N점 합격」이 첫 줄 「최고 N점 합격」과 겹침(2회 이상 응시).

## 근본 원인
[[DEC-0352-app-wide-polish-standards]] 적용 뒤 남은 호출부.
