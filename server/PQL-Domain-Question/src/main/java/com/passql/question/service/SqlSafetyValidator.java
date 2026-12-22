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

@Slf4j
@Component
@RequiredArgsConstructor
public class SqlSafetyValidator {
    // 설정 조회 실패 시 SQL 최대 길이 (문자 수, 마이그레이션 기본값과 같은 값)
    private static final int DEFAULT_SQL_MAX_LENGTH = 2000;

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
