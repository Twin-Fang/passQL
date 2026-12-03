package com.passql.question.dto;

import com.passql.question.constant.ChoiceSetPolicy;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.entity.Question;
import com.passql.question.entity.QuestionChoiceSetItem;

import java.util.List;

/**
 * 형식 검사 입력 문항 1개 (#905): 지문·힌트·스키마(DDL·샘플)·실행형 여부·보기
 * 실행형 여부: 지문 표를 스키마로 옮기는 자동 정리 판단용 (실행형은 샘플이 채점에 쓰여 자동 변환 안 함)
 * 그림 여부: 보기 앞 ①~④ 가 그림 번호를 가리키는지 판단용 (#1236)
 * 정답 SQL·결과 비교 여부(RESULT_MATCH, 보기가 결과 값): 스키마 컬럼 사용 판정용 (#1274)
 */
public record QuestionFormatInput(
        String stem,
        String hint,
        String schemaDdl,
        String schemaSampleData,
        Boolean isExecutable,
        List<QuestionFormatChoice> choices,
        Boolean hasFigure,
        String answerSql,
        Boolean isResultMatch
) {

    /** 그림·정답 SQL 없는 문항 */
    public QuestionFormatInput(String stem, String hint, String schemaDdl, String schemaSampleData,
                               Boolean isExecutable, List<QuestionFormatChoice> choices) {
        this(stem, hint, schemaDdl, schemaSampleData, isExecutable, choices, false, null, false);
    }

    /** 가져오기 JSON 항목 (실행 모드 문자열이 EXECUTABLE 일 때만 실행형) */
    public static QuestionFormatInput from(QuestionExportDto item) {
        List<QuestionFormatChoice> choices = item.choices() == null ? List.of()
                : item.choices().stream().map(QuestionFormatChoice::from).toList();
        return new QuestionFormatInput(item.stem(), item.hint(), item.schemaDdl(), item.schemaSampleData(),
                ExecutionMode.EXECUTABLE.name().equalsIgnoreCase(item.executionMode()), choices,
                item.figureSvg() != null && !item.figureSvg().isBlank(),
                item.answerSql(), ChoiceSetPolicy.RESULT_MATCH.name().equalsIgnoreCase(item.choiceSetPolicy()));
    }

    /** 저장된 문제 + 세트 보기 (보기 없으면 빈 목록) */
    public static QuestionFormatInput from(Question question, List<QuestionChoiceSetItem> choiceItems) {
        List<QuestionFormatChoice> choices = choiceItems.stream().map(QuestionFormatChoice::from).toList();
        return new QuestionFormatInput(question.getStem(), question.getHint(), question.getSchemaDdl(),
                question.getSchemaSampleData(), question.getExecutionMode() == ExecutionMode.EXECUTABLE, choices,
                question.getFigureSvg() != null && !question.getFigureSvg().isBlank(),
                question.getAnswerSql(), question.getChoiceSetPolicy() == ChoiceSetPolicy.RESULT_MATCH);
    }

    /** 보기 없는 문제 필드만 (관리자 직접 등록·편집) */
    public static QuestionFormatInput withoutChoices(String stem, String hint, String schemaDdl,
                                                     String schemaSampleData, ExecutionMode executionMode,
                                                     String answerSql, ChoiceSetPolicy choiceSetPolicy) {
        return new QuestionFormatInput(stem, hint, schemaDdl, schemaSampleData,
                executionMode == ExecutionMode.EXECUTABLE, List.of(), false,
                answerSql, choiceSetPolicy == ChoiceSetPolicy.RESULT_MATCH);
    }
}
