---
type: issue
id: ISS-0581
created: 2026-12-22
topics: [design-system]
symptoms: ["큰 글자 날짜 줄바꿈", "준비도 고리 글자 겹침", "순위표 닉네임 어긋남", "textScaler"]
root_cause: "글자를 담는 칸 폭이 고정값이고 고리 안 여백이 고리 두께뿐이었다"
status: resolved
resolution: "[[ISS-0581-large-text-fixed-width-layout-break-report]]"
related: []
source: "https://github.com/Twin-Fang/passQL/issues/1301"
---

# ISS-0581: 큰 글자에서 시험 일정 날짜, 준비도 고리, 순위표 배치 깨짐

GitHub #1301 (원본: 이슈 본문). 원인: 글자를 담는 칸 폭이 고정값이고 고리 안 여백이 고리 두께뿐이었다.
