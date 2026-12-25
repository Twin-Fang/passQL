package com.passql.question.service;

import com.passql.meta.constant.AppSettingKeys;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.meta.service.AppSettingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.postgresql.core.Parser;
import org.springframework.stereotype.Component;

import java.sql.SQLException;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Slf4j
@Component
@RequiredArgsConstructor
public class SqlSafetyValidator {
    // 설정 조회 실패 시 SQL 최대 길이 (문자 수, 마이그레이션 기본값과 같은 값)
    private static final int DEFAULT_SQL_MAX_LENGTH = 2000;
    // 주석 시작, 문자열 3가지(일반, E, 달러 인용), 따옴표 식별자, 일반 낱말
    private static final Pattern TOKEN = Pattern.compile(
            "--[^\\r\\n]*|/\\*|(?<unicode>[uU]&[\"'])|[eE]'(?:\\\\.|''|[^'\\\\])*'|'(?:''|[^'])*'"
                    + "|(?<tag>\\$(?:[\\p{L}_][\\p{L}\\p{N}_]*)?\\$)(?s:.*?)\\k<tag>"
                    + "|\"(?<quoted>(?:\"\"|[^\"])*)\"|(?<word>[\\p{L}_][\\p{L}\\p{N}_$]*)");

    private final AppSettingService appSettingService;

    public void validate(String sql) {
        if (sql == null || sql.isBlank()) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE);
        }

        String trimmed = sql.strip().toUpperCase();

        // SELECT 또는 WITH 구문만 허용
        if (!trimmed.startsWith("SELECT") && !trimmed.startsWith("WITH")) {
            throw new CustomException(ErrorCode.NOT_SELECT);
        }

        // 다중 문장 금지 (#1293)
        if (countStatements(sql) > 1) {
            throw new CustomException(ErrorCode.MULTIPLE_STATEMENTS);
        }

        // 최대 길이 제한 (app_setting에서 읽되, 실패 시 기본값 2000 사용)
        int maxLength;
        try {
            maxLength = appSettingService.getInt(AppSettingKeys.SANDBOX_SQL_MAX_LENGTH);
        } catch (Exception e) {
            log.warn("[sql validate] max length setting unavailable, using default : default={}, cause={}",
                DEFAULT_SQL_MAX_LENGTH, e.getClass().getSimpleName());
            maxLength = DEFAULT_SQL_MAX_LENGTH;
        }
        if (sql.length() > maxLength) {
            throw new CustomException(ErrorCode.TOO_LONG);
        }

        // 서버 관리 기능 거부 (보조 확인, 기본 차단은 실행용 DB 권한)
        if (usesServerFeature(sql)) {
            throw new CustomException(ErrorCode.SQL_NOT_ALLOWED);
        }
    }

    /** 문자열·주석을 뺀 식별자 중 서버 기능 이름이 있는지 (따옴표 식별자 포함, 유니코드 이스케이프 표기는 거부) */
    private static boolean usesServerFeature(String sql) {
        Matcher matcher = TOKEN.matcher(sql);
        int from = 0;
        while (matcher.find(from)) {
            from = matcher.end();
            if (matcher.group("unicode") != null) return true;
            if (matcher.group().equals("/*")) {
                from = endOfBlockComment(sql, from);
                continue;
            }
            String name = matcher.group("quoted") != null ? matcher.group("quoted") : matcher.group("word");
            if (name != null && isServerFeatureName(name.toLowerCase(Locale.ROOT))) return true;
        }
        return false;
    }

    private static boolean isServerFeatureName(String name) {
        return name.startsWith("pg_") || name.startsWith("dblink") || name.equals("set_config") || name.contains("_to_xml");
    }

    /** 중첩 가능한 블록 주석의 끝 위치 (닫히지 않으면 문장 끝) */
    private static int endOfBlockComment(String sql, int from) {
        int depth = 1;
        for (int index = from; index < sql.length() - 1; index++) {
            if (sql.startsWith("/*", index)) {
                depth++;
                index++;
            } else if (sql.startsWith("*/", index)) {
                index++;
                if (--depth == 0) return index + 1;
            }
        }
        return sql.length();
    }

    /**
     * 실행 드라이버(pgJDBC)와 같은 규칙으로 문장 나누기
     * 직접 만든 정규식은 따옴표 식별자·주석 안의 ' 를 잘못 읽어 다중 문장이 통과했음
     */
    private int countStatements(String sql) {
        try {
            // (standard_conforming_strings, 파라미터 없음, 문장 분리, 배치 재작성 없음, 식별자 인용 없음)
            return Parser.parseJdbcSql(sql, true, false, true, false, false).size();
        } catch (SQLException e) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE);
        }
    }
}
