package com.passql.question.service;

import com.passql.common.exception.CustomException;
import com.passql.meta.service.AppSettingService;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertThrows;

/** 다중 문장 거부와 정상 SQL 통과 (#1293) */
class SqlSafetyValidatorTest {

    private final SqlSafetyValidator validator = new SqlSafetyValidator(Mockito.mock(AppSettingService.class, invocation -> 2000));

    @Test
    void rejectsSecondStatementHiddenByQuoteInIdentifierOrComment() {
        assertThrows(CustomException.class, () -> validator.validate("SELECT 1 AS \"'\"; SELECT 2; SELECT 1 AS \"'\""));
        assertThrows(CustomException.class, () -> validator.validate("SELECT 1 -- '\n; SELECT 2; SELECT 1 -- '"));
    }

    @Test
    void allowsSemicolonInsideLiteralsAndComments() {
        assertDoesNotThrow(() -> validator.validate("SELECT ';' AS s;"));
        assertDoesNotThrow(() -> validator.validate("SELECT $$a;b$$ AS s"));
        assertDoesNotThrow(() -> validator.validate("SELECT E'\\';' AS s /* ; */"));
    }
}
