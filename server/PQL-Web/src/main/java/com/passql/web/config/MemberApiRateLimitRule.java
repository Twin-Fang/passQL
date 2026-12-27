package com.passql.web.config;

import lombok.Getter;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpMethod;
import org.springframework.util.AntPathMatcher;

import java.util.Arrays;
import java.util.List;

/**
 * 회원 API 요청 제한 규칙 (비싼 경로 위주): 경로 > 창(초)당 최대 요청 수, 기준(IP 또는 회원)
 * 로그인은 IP 기준(미인증), 그 외 회원 기준(토큰 없으면 IP)
 */
@Getter
@RequiredArgsConstructor
public enum MemberApiRateLimitRule {

    // 소셜 로그인 (IP 당 분당 20회, 토큰 교환·외부 검증 호출)
    LOGIN(HttpMethod.POST, "/api/auth/login", 20, 60, true),
    // 인가 코드 로그인 (IP 당 분당 20회, #509)
    LOGIN_WITH_AUTHORIZATION_CODE(HttpMethod.POST, "/api/auth/login/code", 20, 60, true),
    // 토큰 재발급 (IP 당 분당 60회)
    TOKEN_REISSUE(HttpMethod.POST, "/api/auth/reissue", 60, 60, true),
    // AI 선택지 생성 SSE (회원당 분당 30회)
    CHOICE_GENERATION(HttpMethod.POST, "/api/questions/*/generate-choices", 30, 60, false),
    // AI 선택지 생성 하루 상한 (회원당 300회, 분당 제한만으로는 LLM 비용이 계속 쌓임, #1295)
    CHOICE_GENERATION_DAILY(HttpMethod.POST, "/api/questions/*/generate-choices", 300, 86_400, false),
    // AI 오류 해설·차이 해설 (회원당 분당 20회)
    AI_EXPLANATION(HttpMethod.POST, "/api/ai/**", 20, 60, false),
    // 선택지 해설 조회·생성 중 재조회 (회원당 분당 120회, 1.5초 간격 재조회 허용, 생성은 세트당 1회로 DB 가 막음, #521)
    CHOICE_EXPLANATION_READ(HttpMethod.GET, "/api/ai/choice-explanation", 120, 60, false),
    // AI 학습 코멘트 (회원당 분당 10회, 캐시 밖 요청은 LLM 호출, #879)
    AI_COMMENT(HttpMethod.GET, "/api/progress/ai-comment", 10, 60, false),
    // App Store 거래 정리 문의 (회원당 분당 10회, 서명 검증·기록 저장, #1389)
    APP_STORE_DISPOSE(HttpMethod.POST, "/api/billing/app-store/dispose", 10, 60, false),
    // 샌드박스 SQL 실행 (회원당 분당 60회)
    SQL_EXECUTION(HttpMethod.POST, "/api/questions/*/execute", 60, 60, false),
    // 문제 신고 (회원당 분당 10회, #1296)
    QUESTION_REPORT(HttpMethod.POST, "/api/questions/*/report", 10, 60, false),
    // 알림함 조회 (회원당 분당 120회, 개수·목록 재조회)
    NOTIFICATION_INBOX_READ(HttpMethod.GET, "/api/members/me/notifications/**", 120, 60, false),
    // 알림함 읽음 처리 (회원당 분당 120회)
    NOTIFICATION_INBOX_MARK_READ(HttpMethod.POST, "/api/members/me/notifications/**", 120, 60, false),
    // 가답안 OMR 제출 (IP 당 분당 30회, 비로그인 공개, #1075)
    EXAM_ANSWER_SHEET_SUBMIT(HttpMethod.POST, "/api/exam-answers/*/*/sheets", 30, 60, true),
    // 내 가답안 조회 (IP 당 분당 60회)
    EXAM_ANSWER_SHEET_READ(HttpMethod.GET, "/api/exam-answers/*/*/sheets/*", 60, 60, true),
    // 회차 가답안 조회 (IP 당 분당 120회, 응답은 60초 캐시)
    EXAM_ANSWER_ROUND_READ(HttpMethod.GET, "/api/exam-answers/**", 120, 60, true);

    private static final AntPathMatcher PATH_MATCHER = new AntPathMatcher();

    private final HttpMethod method;
    private final String pathPattern;
    private final int maxRequestsPerWindow;
    private final int windowSeconds;
    // true: 클라이언트 IP 기준, false: 회원 기준
    private final boolean isKeyedByClientIp;

    public boolean matches(String requestMethod, String path) {
        return method.matches(requestMethod) && PATH_MATCHER.match(pathPattern, path);
    }

    /** 요청 > 맞는 규칙 전부, 선언 순서 (분당·하루 상한을 함께 적용) */
    public static List<MemberApiRateLimitRule> findMatchingRules(String requestMethod, String path) {
        return Arrays.stream(values()).filter(rule -> rule.matches(requestMethod, path)).toList();
    }
}
