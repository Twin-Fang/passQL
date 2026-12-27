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
    void rejectsServerFeatureNamesInAnySpelling() {
        for (String sql : new String[] {
                "SELECT pg_sleep(1)", "SELECT PG_CATALOG.PG_SLEEP(1)", "SELECT \"pg_sleep\"(1)",
                "SELECT pg_catalog . \"set_config\"('a.b', 'c', false)", "SELECT /* /* */ */ pg_sleep(1)",
                "SELECT U&\"pg\\005Fsleep\"(1)", "SELECT query_to_xml('select 1', true, false, '')"}) {
            assertThrows(CustomException.class, () -> validator.validate(sql), sql);
        }
    }

    @Test
    void allowsNamesInsideStringsAndComments() {
        for (String sql : new String[] {
                "SELECT 'pg_sleep' AS word", "SELECT 1 -- pg_sleep", "SELECT /* set_config */ 1",
                "SELECT $$pg_sleep$$", "SELECT E'it\\'s pg_x'", "SELECT page_id, apg_total FROM page"}) {
            assertDoesNotThrow(() -> validator.validate(sql), sql);
        }
    }
}
