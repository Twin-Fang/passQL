package com.passql.ai.client;

import com.passql.ai.constant.AiProvider;
import lombok.Getter;

/**
 * 제공자 호출 실패 공통 예외: 상태 코드·응답 본문 일부 > 다음 연결 시도 여부 판정 재료 (#695)
 * statusCode null = 응답 없이 실패 (타임아웃·연결 오류·키 미설정)
 */
@Getter
public class AiProviderException extends RuntimeException {

    // 판정·로그에 남길 응답 본문 최대 길이
    private static final int RESPONSE_BODY_SNIPPET_MAXIMUM_LENGTH = 300;

    private final AiProvider provider;
    private final Integer statusCode;
    private final String responseBodySnippet;
    // 200 이지만 쓸 수 없는 응답의 종류 (예: REFUSAL_CYBER, MAX_TOKENS, EMPTY), HTTP 실패면 null
    private final String unusableResponseKind;

    public AiProviderException(AiProvider provider, Integer statusCode, String responseBody, Throwable cause) {
        this(provider, statusCode, responseBody, cause, null);
    }

    private AiProviderException(AiProvider provider, Integer statusCode, String responseBody, Throwable cause,
                                String unusableResponseKind) {
        super(provider + " call failed" + (statusCode == null ? "" : " (" + statusCode + ")")
                + (unusableResponseKind == null ? "" : " : " + unusableResponseKind), cause);
        this.provider = provider;
        this.statusCode = statusCode;
        this.responseBodySnippet = responseBody == null ? ""
                : responseBody.substring(0, Math.min(responseBody.length(), RESPONSE_BODY_SNIPPET_MAXIMUM_LENGTH));
        this.unusableResponseKind = unusableResponseKind;
    }

    /** 200 응답이지만 본문을 쓸 수 없음 (거절·토큰 상한·빈 응답) > 상태 코드 없음 = 다음 연결 시도 대상 (#1232) */
    public static AiProviderException unusableResponse(AiProvider provider, String unusableResponseKind) {
        return new AiProviderException(provider, null, null, null, unusableResponseKind);
    }

    /** 호출 기록 errorType: {제공자}_{상태 코드}, {제공자}_{쓸 수 없는 응답 종류}, {제공자}_NO_RESPONSE */
    public String toErrorType() {
        if (statusCode != null) return provider + "_" + statusCode;
        return provider + "_" + (unusableResponseKind == null ? "NO_RESPONSE" : unusableResponseKind);
    }
}
