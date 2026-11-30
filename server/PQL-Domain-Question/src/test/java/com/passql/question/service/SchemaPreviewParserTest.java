package com.passql.question.service;

import com.passql.question.dto.QuestionSchemaTable;
import org.junit.jupiter.api.Test;

import java.util.Arrays;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

/** 미리보기 표 값 표시 (#1236): TO_DATE 입력식이 원문 그대로 보이던 사례 */
class SchemaPreviewParserTest {

    @Test
    void TO_DATE_입력식은_날짜_문자열로_보여_준다() {
        List<QuestionSchemaTable> tables = SchemaPreviewParser.parse(
                "CREATE TABLE ORD (ID INT, ORDER_DT DATE, PAID_AT TIMESTAMP);",
                "INSERT INTO ORD VALUES (1, TO_DATE('2026-01-01','YYYY-MM-DD'), to_timestamp('2026-01-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));\n"
                        + "INSERT INTO ORD VALUES (2, DATE '2026-02-01', NULL);");
        assertThat(tables.get(0).sampleRows()).containsExactly(
                Arrays.asList("1", "2026-01-01", "2026-01-02 10:00:00"),
                Arrays.asList("2", "2026-02-01", null));
    }
}
