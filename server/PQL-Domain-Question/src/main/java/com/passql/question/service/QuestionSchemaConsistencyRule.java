package com.passql.question.service;

import com.passql.question.constant.QuestionFormatViolationReason;
import com.passql.question.dto.QuestionFormatChoice;
import com.passql.question.dto.QuestionFormatInput;
import com.passql.question.dto.QuestionFormatViolation;
import com.passql.question.dto.QuestionSchemaColumn;
import com.passql.question.dto.QuestionSchemaTable;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * 스키마 표 정합성 규칙 (#1274): 컬럼 미사용 표 거부, 지문 CREATE TABLE 과 스키마 컬럼 불일치 거부
 * 스키마 표는 문제 화면에 그대로 보임 > 문제와 무관한 표·다른 컬럼은 풀이자를 헷갈리게 함
 */
final class QuestionSchemaConsistencyRule {

    // 컬럼 이름 없이 모든 컬럼을 쓰는 SQL 2형태: SELECT *·별칭.*·", *" 와 NATURAL JOIN (마크다운 ** 는 제외)
    private static final Pattern ALL_COLUMNS_REFERENCE = Pattern.compile(
            "(?:\\bSELECT\\s+(?:(?:DISTINCT|ALL)\\s+)?|,\\s*|[A-Za-z0-9_\"]\\.)\\*(?!\\*)|\\bNATURAL\\s+(?:\\w+\\s+){0,2}JOIN\\b",
            Pattern.CASE_INSENSITIVE);

    private QuestionSchemaConsistencyRule() {
    }

    /**
     * 실행형: 컬럼이 지문·정답 SQL·힌트(결과 비교가 아니면 SQL 보기 포함) 어디에도 없는 스키마 표 > 위반
     * 개념형 미적용: 지문 없이 SQL 보기에서만 표를 쓰는 개념 문항이 정상
     */
    static List<QuestionFormatViolation> findUnusedTableViolations(QuestionFormatInput input,
                                                                   List<QuestionSchemaTable> schemaTables) {
        if (!Boolean.TRUE.equals(input.isExecutable())) return List.of();
        String referencingText = collectReferencingText(input);
        if (ALL_COLUMNS_REFERENCE.matcher(referencingText).find()) return List.of();
        return schemaTables.stream()
                .filter(table -> table.columns().stream().noneMatch(column -> isWordIn(column.name(), referencingText)))
                .map(table -> new QuestionFormatViolation(QuestionFormatViolationReason.SCHEMA_TABLE_COLUMNS_UNUSED,
                        QuestionFormatRule.LOCATION_SCHEMA, "표 " + table.tableName()
                        + " 의 컬럼을 지문, 정답 SQL, 힌트가 쓰지 않음 > 문제에서 실제로 쓰는 표로 바꾸기", false))
                .toList();
    }

    /** 지문 코드 블록의 CREATE TABLE 과 이름이 같은 스키마 표: 컬럼 구성(대소문자 무시, 순서 무관)이 다르면 위반 */
    static List<QuestionFormatViolation> findStemTableDefinitionViolations(StemMarkdownLayout layout,
                                                                           List<QuestionSchemaTable> schemaTables) {
        List<QuestionFormatViolation> violations = new ArrayList<>();
        for (StemMarkdownLayout.CodeBlock codeBlock : layout.codeBlocks()) {
            for (QuestionSchemaTable stemTable : SchemaPreviewParser.parse(codeBlock.content(), null)) {
                for (QuestionSchemaTable schemaTable : schemaTables) {
                    if (!schemaTable.tableName().equalsIgnoreCase(stemTable.tableName())) continue;
                    if (toUpperColumnNames(schemaTable).equals(toUpperColumnNames(stemTable))) continue;
                    violations.add(new QuestionFormatViolation(QuestionFormatViolationReason.STEM_TABLE_DEFINITION_MISMATCH,
                            QuestionFormatRule.LOCATION_STEM + " SQL " + codeBlock.ordinal(),
                            "표 " + stemTable.tableName() + " 컬럼 불일치: 지문 " + toUpperColumnNames(stemTable)
                                    + " <-> 스키마 " + toUpperColumnNames(schemaTable), false));
                }
            }
        }
        return violations;
    }

    // 컬럼 사용 판정 대상: 지문, 정답 SQL, 힌트 + SQL 보기 (결과 비교 정책의 보기는 결과 값이라 제외)
    private static String collectReferencingText(QuestionFormatInput input) {
        List<String> texts = new ArrayList<>();
        texts.add(input.stem());
        texts.add(input.answerSql());
        texts.add(input.hint());
        if (!Boolean.TRUE.equals(input.isResultMatch())) {
            input.choices().stream()
                    .filter(choice -> Boolean.TRUE.equals(choice.isSqlBody()))
                    .map(QuestionFormatChoice::body)
                    .forEach(texts::add);
        }
        texts.removeIf(text -> text == null);
        return String.join("\n", texts);
    }

    // 단어 경계 (영문·숫자·밑줄), 대소문자 무시, 뒤에 붙는 한글 조사는 허용
    private static boolean isWordIn(String word, String text) {
        return Pattern.compile("(?<![A-Za-z0-9_])" + Pattern.quote(word) + "(?![A-Za-z0-9_])", Pattern.CASE_INSENSITIVE)
                .matcher(text)
                .find();
    }

    private static Set<String> toUpperColumnNames(QuestionSchemaTable table) {
        Set<String> columnNames = new LinkedHashSet<>();
        for (QuestionSchemaColumn column : table.columns()) {
            columnNames.add(column.name().toUpperCase(Locale.ROOT));
        }
        return columnNames;
    }
}
