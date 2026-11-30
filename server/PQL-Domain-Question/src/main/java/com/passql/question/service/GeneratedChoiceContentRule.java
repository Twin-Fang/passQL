package com.passql.question.service;

import com.passql.ai.dto.GeneratedChoiceDto;
import com.passql.question.constant.QuestionFormatViolationReason;
import com.passql.question.dto.QuestionFormatChoice;
import com.passql.question.entity.Question;

import java.util.List;
import java.util.Set;

/**
 * AI 생성 보기 세트 내용 검사 (#1236): 저장 전 거부 > 같은 시도 재생성
 * 거부 4개: 빈 본문, 본문 중복, 이름표만 보기·작성 중간 글·앞 번호 중복(QuestionFormatRule 8)
 * 줄표·SQL 서식 같은 형식 위반은 기존대로 정리·기록만 (ChoiceSetSaveService)
 */
final class GeneratedChoiceContentRule {

    // 생성 거부 사유 (형식 규칙 8 보기 내용)
    private static final Set<QuestionFormatViolationReason> REJECTED_REASONS = Set.of(
            QuestionFormatViolationReason.CHOICE_LABEL_ONLY,
            QuestionFormatViolationReason.CHOICE_DRAFT_NOTE,
            QuestionFormatViolationReason.CHOICE_NUMBER_PREFIX_DUPLICATED);

    private GeneratedChoiceContentRule() {
    }

    /** 생성 보기 목록 > 거부 사유 (통과 시 null) */
    static String findRejectReason(Question question, List<GeneratedChoiceDto> choices, boolean isSqlBody) {
        for (GeneratedChoiceDto choice : choices) {
            if (choice.body() == null || choice.body().isBlank()) {
                return "empty body: " + choice.key();
            }
        }
        if (ChoiceBodyDuplicateFinder.findDuplicateBody(choices.stream().map(GeneratedChoiceDto::body).toList()) != null) {
            return "duplicate body";
        }
        boolean hasFigure = question.getFigureSvg() != null && !question.getFigureSvg().isBlank();
        for (GeneratedChoiceDto choice : choices) {
            QuestionFormatChoice formatChoice = new QuestionFormatChoice(choice.key(), isSqlBody, choice.body(), choice.rationale());
            boolean isRejected = QuestionFormatRule.findChoiceViolations(formatChoice).stream()
                    .anyMatch(violation -> REJECTED_REASONS.contains(violation.reason()))
                    || !QuestionFormatRule.findChoiceNumberPrefixViolations(formatChoice, question.getStem(), hasFigure).isEmpty();
            if (isRejected) {
                return "choice content rule 8: " + choice.key();
            }
        }
        return null;
    }
}
