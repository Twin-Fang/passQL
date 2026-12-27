package com.passql.application.concept.admin.dto;

/**
 * 순서가 바뀌어 저장될 확인 문제 1건: 회원이 고른 답은 순서 위치를 따라감
 *
 * @param storedSortOrder   지금 저장된 순서
 * @param incomingSortOrder 묶음의 순서
 */
public record ConceptReorderedQuestion(String tagKey, String conceptTitle, String stem,
                                       int storedSortOrder, int incomingSortOrder) {
}
