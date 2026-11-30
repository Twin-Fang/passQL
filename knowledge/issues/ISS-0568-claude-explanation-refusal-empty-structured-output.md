---
type: issue
id: ISS-0568
created: 2026-11-30
topics: [ai, practice]
symptoms: ["AI 해설을 만들지 못했어요", "AI 해설 생성 0건", "claude:chatStructured 출력 토큰 0", "응답 필드 전부 빈 값 검증 거부", reasoning_extraction, "Claude 거절 HTTP 200", stop_reason, "다시 시도 무효", "attempts exhausted", "배열을 문자열로 감싼 응답 502", workingNotes, ClaudeClient]
root_cause: "해설 스키마 맨 앞 비노출 풀이 메모 칸(workingNotes)이 Claude reasoning_extraction 거절을 일으켰고, 강제 도구 호출이라 빈 {}가 남았으며, ClaudeClient가 stop_reason을 안 봐 거절을 성공으로 기록(Gemini로 안 넘어감), 재생성 조건이 실패 3회 미만뿐이라 다시 시도도 영구 실패"
status: resolved
resolution: "[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]"
related: ["[[ISS-0568-claude-explanation-refusal-empty-structured-output-report]]", "[[DEC-0361-explanation-no-hidden-notes-claude-structured-output]]", "[[DEC-0362-claude-unusable-response-is-failure-next-connection]]", "[[DEC-0363-failed-explanation-user-retry-after-cooldown]]", "[[DEC-0194-explanation-working-notes-evidence-priority]]", "[[ISS-0417-sequential-execution-explanation-errors]]"]
source: "https://github.com/Twin-Fang/passQL/issues/1232"
---

# ISS-0568: AI 해설이 만들어지지 않음 (Claude 구조화 응답이 비어 검증 거부, 다시 시도 무효)

GitHub #1232. 사용자 실사용 제보(2026-11-30).

## 증상
- 채점 결과 AI 해설이 「AI 해설을 만들지 못했어요」로만 나옴. 보기 해설(DIFF_EXPLAIN) 생성 2026-11-23 이후 0건.
- `claude:chatStructured`(claude-haiku-5-5) 11-27 30건, 11-30 6건 모두 성공 기록인데 출력 토큰 0 > 빈 값 검증 거부.
- 같은 시각 AI 서버 보기 생성도 같은 모델이 배열을 문자열로 감싸 스키마 위반(502).
- 「다시 시도」는 50ms대로 바로 실패(attempts exhausted).

## 재현 조건
실행 결과 문제 풀이 후 채점 결과 화면(예: 문항 f16c23ee, 보기 세트 0eeb8ae5).

## 근본 원인
네 가지 겹침(리포트): 비노출 메모 칸 `workingNotes`([[DEC-0194-explanation-working-notes-evidence-priority]], #716) > Claude `reasoning_extraction` 거절(출력 0토큰, HTTP 200) / 강제 도구 호출이라 빈 `{}` 입력 / `ClaudeClient`가 `stop_reason` 미확인 > 성공 기록, Gemini로 안 넘김 / 재생성 조건이 「실패 3회 미만」 하나 > 10분 백필이 3회를 다 쓰면 영구 실패.
