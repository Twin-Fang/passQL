package com.passql.question.service;

import com.passql.question.dto.QuestionSchemaTable;
import org.junit.jupiter.api.Test;

import java.util.Arrays;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

/** 미리보기 표 (#1236): TO_DATE 입력식 표시, 지문 실행 DML 제외 */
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

    // 샘플 끝 지문 DML (실행 순서 문항) > 시작 상태만, 샘플 전체가 지문에 있으면 그대로
    @Test
    void 샘플_끝에_덧붙인_지문_DML은_미리보기에서_뺀다() {
        String ddl = "CREATE TABLE EMP (EMP_ID INT, ENAME VARCHAR(10));";
        String sample = "INSERT INTO EMP VALUES (1, 'A');\nINSERT INTO EMP VALUES (2, 'B');\n"
                + "INSERT  INTO emp VALUES (3, 'C');\nUPDATE EMP SET ENAME = 'D' WHERE EMP_ID = 3;";
        String stem = "아래 문장을 순서대로 실행한 뒤 결과는?\n\n```sql\nINSERT INTO EMP VALUES (3, 'C');\n"
                + "UPDATE EMP SET ENAME = 'D' WHERE EMP_ID = 3;\n\nSELECT * FROM EMP;\n```";
        assertThat(SchemaPreviewParser.parse(ddl, sample, stem).get(0).sampleRows()).containsExactly(
                List.of("1", "A"), List.of("2", "B"));

        String startDataStem = "아래 데이터를 넣었다.\n\n```sql\nINSERT INTO EMP VALUES (1, 'A');\nINSERT INTO EMP VALUES (2, 'B');\n```";
        String startDataSample = "INSERT INTO EMP VALUES (1, 'A');\nINSERT INTO EMP VALUES (2, 'B');";
        assertThat(SchemaPreviewParser.parse(ddl, startDataSample, startDataStem).get(0).sampleRows()).hasSize(2);
    }
}
