package com.passql.application.concept.admin;

import com.passql.application.concept.admin.dto.ConceptBundle;
import com.passql.application.concept.admin.dto.ConceptBundleCheckQuestion;
import com.passql.application.concept.admin.dto.ConceptBundleChoice;
import com.passql.application.concept.admin.dto.ConceptBundleImportResult;
import com.passql.application.concept.admin.dto.ConceptBundleItem;
import com.passql.application.concept.admin.dto.ConceptBundleItemIssue;
import com.passql.application.concept.admin.dto.ConceptBundleValidationResult;
import com.passql.application.concept.admin.dto.ConceptReorderedQuestion;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.meta.constant.ConceptPublishStatus;
import com.passql.meta.entity.ConceptCheckChoice;
import com.passql.meta.entity.ConceptCheckQuestion;
import com.passql.meta.entity.ConceptDoc;
import com.passql.meta.entity.ConceptTag;
import com.passql.meta.entity.Topic;
import com.passql.meta.repository.ConceptCheckChoiceRepository;
import com.passql.meta.repository.ConceptCheckQuestionRepository;
import com.passql.meta.repository.ConceptDocRepository;
import com.passql.meta.repository.ConceptTagRepository;
import com.passql.meta.repository.TopicRepository;
import com.passql.question.entity.QuestionConceptTag;
import com.passql.question.repository.QuestionConceptTagRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * 개념 묶음 저장: 검증 > tagKey 기준 생성·갱신 > 본문 > 확인 문제 교체(같은 순서는 UUID 유지) > 관련 문제 연결 교체 (한 트랜잭션)
 * 확인 문제 순서가 바뀌는 묶음은 바뀌는 수를 확인한 요청만 저장
 * 새 개념은 초안, 기존 공개 개념은 공개 유지. 회원 진행 기록은 건드리지 않음
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ConceptBundleImportService {

    // 검증 실패 메시지에 담는 문제 최대 건수
    private static final int ISSUE_MESSAGE_LIMIT = 20;

    private final ConceptBundleValidator validator;
    private final TopicRepository topicRepository;
    private final ConceptTagRepository conceptTagRepository;
    private final ConceptDocRepository conceptDocRepository;
    private final ConceptCheckQuestionRepository checkQuestionRepository;
    private final ConceptCheckChoiceRepository checkChoiceRepository;
    private final QuestionConceptTagRepository questionConceptTagRepository;

    /** 검증만 (저장 없음) */
    public ConceptBundleValidationResult validate(ConceptBundle bundle) {
        return validator.validate(bundle);
    }

    /** 저장 전 확인: 순서가 바뀌어 저장될 확인 문제 (저장 없음) */
    public List<ConceptReorderedQuestion> findReorderedQuestions(ConceptBundle bundle) {
        assertValid(bundle);
        return bundle.concepts().stream()
            .flatMap(item -> conceptTagRepository.findByTagKey(item.tagKey()).stream()
                .flatMap(concept -> findReordered(item, checkQuestionRepository
                    .findByConceptTagUuidOrderBySortOrderAsc(concept.getConceptTagUuid())).stream()))
            .toList();
    }

    /**
     * 묶음 저장: 검증 > 순서 변경 확인 > 저장, 실패면 아무것도 저장하지 않음
     *
     * @param confirmedReorderCount 관리자가 확인한 순서 변경 수 (확인 전 null)
     */
    @Transactional
    public ConceptBundleImportResult importBundle(ConceptBundle bundle, Integer confirmedReorderCount) {
        // 내용 갱신 전에 셈 (저장하면서 기존 문제의 지문이 바뀜)
        int reorderedCheckQuestionCount = findReorderedQuestions(bundle).size();
        if (reorderedCheckQuestionCount > 0
            && !Integer.valueOf(reorderedCheckQuestionCount).equals(confirmedReorderCount)) {
            throw new CustomException(ErrorCode.INVALID_REQUEST,
                "확인 문제 " + reorderedCheckQuestionCount + "개의 순서가 바뀝니다. 바뀌는 내용을 확인한 뒤 저장해 주세요");
        }
        Map<String, Topic> topicByCode = topicRepository.findByIsActiveTrueOrderBySortOrderAsc().stream()
            .collect(Collectors.toMap(Topic::getCode, Function.identity(), (first, second) -> first));

        int createdCount = 0;
        int updatedCount = 0;
        for (ConceptBundleItem item : bundle.concepts()) {
            boolean isNew = conceptTagRepository.findByTagKey(item.tagKey()).isEmpty();
            ConceptTag concept = saveConcept(item, topicByCode.get(item.topicCode()));
            saveDoc(concept, item);
            replaceCheckQuestions(concept.getConceptTagUuid(), item.checkQuestions());
            replaceRelatedQuestions(concept.getConceptTagUuid(), item.relatedQuestionUuids());
            if (isNew) {
                createdCount++;
            } else {
                updatedCount++;
            }
        }
        log.info("[concept learning] bundle imported : created={}, updated={}, reordered={}",
            createdCount, updatedCount, reorderedCheckQuestionCount);
        return new ConceptBundleImportResult(createdCount, updatedCount, reorderedCheckQuestionCount);
    }

    /** 개념 행 생성·갱신 (새 개념 DRAFT, 기존 공개 상태 유지) */
    private ConceptTag saveConcept(ConceptBundleItem item, Topic topic) {
        ConceptTag concept = conceptTagRepository.findByTagKey(item.tagKey())
            .orElseGet(() -> ConceptTag.builder()
                .tagKey(item.tagKey())
                .publishStatus(ConceptPublishStatus.DRAFT)
                .isActive(true)
                .build());
        concept.setTopicUuid(topic.getTopicUuid());
        concept.setLabelKo(item.title());
        concept.setSummary(item.summary());
        concept.setSortOrder(item.sortOrder());
        concept.setIsActive(true);
        if (concept.getPublishStatus() == null) {
            concept.setPublishStatus(ConceptPublishStatus.DRAFT);
        }
        return conceptTagRepository.save(concept);
    }

    /** 활성 본문 1건 생성·갱신 (핵심만·자세히) */
    private void saveDoc(ConceptTag concept, ConceptBundleItem item) {
        ConceptDoc doc = conceptDocRepository.findFirstByConceptTagUuidAndIsActiveTrue(concept.getConceptTagUuid())
            .orElseGet(() -> ConceptDoc.builder()
                .conceptTagUuid(concept.getConceptTagUuid())
                .isActive(true)
                .build());
        doc.setTitle(item.title());
        doc.setCoreMd(item.coreMd());
        doc.setDetailMd(item.detailMd());
        doc.setIsActive(true);
        conceptDocRepository.save(doc);
    }

    /** 확인 문제 교체: 같은 순서의 문제는 UUID 유지하고 내용만 갱신 (회원 진도가 UUID 기준) > 빠진 순서 삭제 */
    private void replaceCheckQuestions(UUID conceptUuid, List<ConceptBundleCheckQuestion> questions) {
        Map<Integer, ConceptCheckQuestion> remainingByOrder = checkQuestionRepository
            .findByConceptTagUuidOrderBySortOrderAsc(conceptUuid).stream()
            .collect(Collectors.toMap(ConceptCheckQuestion::getSortOrder, Function.identity()));
        for (ConceptBundleCheckQuestion bundleQuestion : questions) {
            ConceptCheckQuestion question = remainingByOrder.remove(bundleQuestion.sortOrder());
            if (question == null) {
                question = ConceptCheckQuestion.builder()
                    .conceptTagUuid(conceptUuid)
                    .sortOrder(bundleQuestion.sortOrder())
                    .build();
            }
            question.setStem(bundleQuestion.stem());
            question.setStemSql(bundleQuestion.stemSql());
            question.setExplanation(bundleQuestion.explanation());
            question.setRereadAnchor(bundleQuestion.rereadAnchor());
            replaceChoices(checkQuestionRepository.save(question).getConceptCheckQuestionUuid(), bundleQuestion.choices());
        }
        checkQuestionRepository.deleteAll(remainingByOrder.values());
    }

    /** 같은 지문(본문 + SQL)이 저장된 순서와 다른 순서로 들어온 문제 */
    private static List<ConceptReorderedQuestion> findReordered(ConceptBundleItem item,
                                                                List<ConceptCheckQuestion> stored) {
        Map<List<String>, Set<Integer>> storedOrdersByStem = stored.stream().collect(Collectors.groupingBy(
            question -> Arrays.asList(question.getStem(), question.getStemSql()),
            Collectors.mapping(ConceptCheckQuestion::getSortOrder, Collectors.toSet())));
        List<ConceptReorderedQuestion> reorderedQuestions = new ArrayList<>();
        for (ConceptBundleCheckQuestion question : item.checkQuestions()) {
            Set<Integer> storedOrders = storedOrdersByStem.get(Arrays.asList(question.stem(), question.stemSql()));
            if (storedOrders != null && !storedOrders.contains(question.sortOrder())) {
                reorderedQuestions.add(new ConceptReorderedQuestion(item.tagKey(), item.title(), question.stem(),
                    Collections.min(storedOrders), question.sortOrder()));
            }
        }
        return reorderedQuestions;
    }

    private void assertValid(ConceptBundle bundle) {
        ConceptBundleValidationResult validation = validator.validate(bundle);
        if (!validation.isValid()) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, toIssueMessage(validation.issues()));
        }
    }

    /** 보기 교체: 같은 키는 갱신 (키 유니크 제약) > 빠진 키 삭제 */
    private void replaceChoices(UUID questionUuid, List<ConceptBundleChoice> choices) {
        Map<String, ConceptCheckChoice> remainingByKey = checkChoiceRepository
            .findByConceptCheckQuestionUuidInOrderBySortOrderAsc(List.of(questionUuid)).stream()
            .collect(Collectors.toMap(ConceptCheckChoice::getChoiceKey, Function.identity()));
        for (int index = 0; index < choices.size(); index++) {
            ConceptBundleChoice bundleChoice = choices.get(index);
            ConceptCheckChoice choice = remainingByKey.remove(bundleChoice.choiceKey());
            if (choice == null) {
                choice = ConceptCheckChoice.builder()
                    .conceptCheckQuestionUuid(questionUuid)
                    .choiceKey(bundleChoice.choiceKey())
                    .build();
            }
            choice.setBody(bundleChoice.body());
            choice.setIsCorrect(Boolean.TRUE.equals(bundleChoice.isCorrect()));
            choice.setRationale(bundleChoice.rationale());
            choice.setSortOrder(index + 1);
            checkChoiceRepository.save(choice);
        }
        checkChoiceRepository.deleteAll(remainingByKey.values());
    }

    /** 관련 문제 연결 교체 (question_concept_tag) */
    private void replaceRelatedQuestions(UUID conceptUuid, List<UUID> relatedQuestionUuids) {
        questionConceptTagRepository.deleteByConceptTagUuid(conceptUuid);
        if (relatedQuestionUuids == null) {
            return;
        }
        relatedQuestionUuids.stream().distinct().forEach(questionUuid -> questionConceptTagRepository.save(
            QuestionConceptTag.builder().questionUuid(questionUuid).conceptTagUuid(conceptUuid).build()));
    }

    private static String toIssueMessage(List<ConceptBundleItemIssue> issues) {
        return issues.stream()
            .limit(ISSUE_MESSAGE_LIMIT)
            .map(issue -> issue.tagKey() + "." + issue.field() + ": " + issue.reason())
            .collect(Collectors.joining("; "));
    }
}
