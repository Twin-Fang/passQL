package com.passql.common.util;

import java.util.regex.Pattern;

/**
 * 저장 글 줄 정리 (#1236): 줄바꿈 LF 통일, 끝 공백·빈 줄 제거
 * 폼 textarea 제출(CRLF)·외부 JSON·AI 응답 등 들어온 경로와 무관하게 같은 모양으로 저장
 */
public final class TextLineNormalizer {

    // 윈도우·옛 맥 줄바꿈 (\r\n, \r)
    private static final Pattern NON_LF_LINE_BREAK = Pattern.compile("\r\n?");
    // 글 끝 공백·줄바꿈 전체
    private static final Pattern TRAILING_WHITESPACE = Pattern.compile("\\s+$");
    // 글 앞 빈 줄 (첫 줄 들여쓰기는 유지)
    private static final Pattern LEADING_BLANK_LINES = Pattern.compile("^(?:[ \\t]*\n)+");

    private TextLineNormalizer() {
    }

    /** 줄바꿈 > LF (null 그대로) */
    public static String toLf(String text) {
        if (text == null) return null;
        return NON_LF_LINE_BREAK.matcher(text).replaceAll("\n");
    }

    /** 줄바꿈 > LF + 앞 빈 줄·끝 공백 제거 (보기 본문·지문처럼 화면에 그대로 그려지는 글) */
    public static String toLfTrimmedBlankEdges(String text) {
        if (text == null) return null;
        String lfText = toLf(text);
        String withoutTrailing = TRAILING_WHITESPACE.matcher(lfText).replaceFirst("");
        return LEADING_BLANK_LINES.matcher(withoutTrailing).replaceFirst("");
    }
}
