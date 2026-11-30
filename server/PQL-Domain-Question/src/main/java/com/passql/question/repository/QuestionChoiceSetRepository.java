package com.passql.question.repository;

import com.passql.question.constant.ChoiceSetSource;
import com.passql.question.constant.ChoiceSetStatus;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.entity.QuestionChoiceSet;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface QuestionChoiceSetRepository extends JpaRepository<QuestionChoiceSet, UUID>, JpaSpecificationExecutor<QuestionChoiceSet> {

    /**
     * 프리페치 캐시 조회: 특정 멤버·특정 문제에 대해 아직 소비되지 않은
     * AI_PREFETCH + status=OK 세트 중 가장 최근 것.
     */
    Optional<QuestionChoiceSet>
        findFirstByQuestionUuidAndGeneratedForMemberUuidAndSourceAndStatusAndConsumedAtIsNullOrderByCreatedAtDesc(
            UUID questionUuid, UUID generatedForMemberUuid,
            ChoiceSetSource source, ChoiceSetStatus status);

    List<QuestionChoiceSet> findByQuestionUuidAndSourceOrderByCreatedAtDesc(UUID questionUuid, ChoiceSetSource source);

    List<QuestionChoiceSet> findByQuestionUuidOrderByCreatedAtDesc(UUID questionUuid);

    /**
     * 연습 모드 재사용 조회: 특정 문제에 대해 status=OK인 선택지 중 가장 최근 것.
     * generatedForMemberUuid 무관 — 다른 사용자가 생성한 것도 재사용 가능.
     */
    Optional<QuestionChoiceSet>
        findFirstByQuestionUuidAndStatusOrderByCreatedAtDesc(
            UUID questionUuid, ChoiceSetStatus status);

    /**
     * 검증 통과 세트 재사용 후보 (#828): 샌드박스 검증 통과·status 일치 최신 5개 (SQL·결과 표 문제)
     * 검증 실패 세트는 재사용하지 않음
     */
    List<QuestionChoiceSet>
        findTop5ByQuestionUuidAndStatusAndSandboxValidationPassedOrderByCreatedAtDesc(
            UUID questionUuid, ChoiceSetStatus status, Boolean sandboxValidationPassed);

    /** 전수 검증 (#828): status 일치 세트 페이지 */
    Page<QuestionChoiceSet> findByStatus(ChoiceSetStatus status, Pageable pageable);

    /** 고정 세트 조회 (#511): 특정 출처(ADMIN_SEED·ADMIN_CURATED) 중 status 일치 최신 1개 */
    Optional<QuestionChoiceSet>
        findFirstByQuestionUuidAndStatusAndSourceInOrderByCreatedAtDesc(
            UUID questionUuid, ChoiceSetStatus status, Collection<ChoiceSetSource> sources);

    /** 프리페치 소비 마킹 — 별도 @Transactional 빈 없이 Repository 레벨에서 직접 처리. */
    @Modifying
    @Transactional
    @Query("UPDATE QuestionChoiceSet q SET q.consumedAt = :consumedAt WHERE q.choiceSetUuid = :choiceSetUuid")
    void markConsumed(UUID choiceSetUuid, LocalDateTime consumedAt);

    @Modifying
    @Transactional
    void deleteByQuestionUuid(UUID questionUuid);

    /**
     * 해설 백필 대상 세트 (#496, #521, #699): OK + 공용 세트 + 해설 필요, 최신 순
     * 공용 세트 2가지: 고정 세트, 문제별 최신 OK AI 세트(연습 모드가 모두에게 주는 세트, 검증 통과 또는 개념 문제)
     * 지난 AI 세트(실전 모드 1인용·밀려난 세트)는 다시 열 때만 생성 (조회 경로)
     * 해설 필요 3가지: 상태 없음, 프롬프트 버전 낡은 READY, 재시도 상한 미만 FAILED
     * 샌드박스 미검증(AI 판단 fallback) 세트는 틀린 해설이 퍼질 수 있어 제외
     */
    @Query("""
            select s.choiceSetUuid from QuestionChoiceSet s
            where s.status = com.passql.question.constant.ChoiceSetStatus.OK
              and (s.source in (com.passql.question.constant.ChoiceSetSource.ADMIN_SEED,
                                com.passql.question.constant.ChoiceSetSource.ADMIN_CURATED)
                   or ((s.sandboxValidationPassed = true
                        or exists (select q.questionUuid from Question q
                                   where q.questionUuid = s.questionUuid
                                     and q.executionMode = com.passql.question.constant.ExecutionMode.CONCEPT_ONLY))
                       and s.createdAt = (select max(latest.createdAt) from QuestionChoiceSet latest
                                          where latest.questionUuid = s.questionUuid
                                            and latest.status = com.passql.question.constant.ChoiceSetStatus.OK)))
              and (s.explanationStatus is null
                   or (s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.READY
                       and (s.explanationPromptVersion is null or s.explanationPromptVersion <> :promptVersion))
                   or (s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.FAILED
                       and coalesce(s.explanationAttemptCount, 0) < :maxAttemptCount))
            order by s.createdAt desc
            """)
    List<UUID> findChoiceSetUuidsNeedingExplanation(@Param("promptVersion") int promptVersion,
                                                    @Param("maxAttemptCount") int maxAttemptCount,
                                                    Pageable pageable);

    /**
     * 해설 생성 맡기 (#521): 조건부 UPDATE 1건 성공한 요청만 생성 (서버 여러 대·동시 요청 중복 호출 방지)
     * 맡을 수 있는 상태 5가지: 없음, 낡은 READY(시도 횟수 1부터), 상한 미만 FAILED,
     * 상한 도달했어도 실패 뒤 대기 지난 FAILED(failedRetryBefore 이전, 사용자 다시 시도용 #1232), 멈춘 GENERATING(staleBefore 이전)
     * @return 1 맡음, 0 다른 요청이 생성 중이거나 맡을 필요 없음
     */
    @Modifying
    @Transactional
    @Query("""
            update QuestionChoiceSet s
               set s.explanationAttemptCount = case
                       when s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.READY then 1
                       else coalesce(s.explanationAttemptCount, 0) + 1 end,
                   s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.GENERATING,
                   s.explanationStatusChangedAt = :now
             where s.choiceSetUuid = :choiceSetUuid
               and (s.explanationStatus is null
                    or (s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.READY
                        and (s.explanationPromptVersion is null or s.explanationPromptVersion <> :promptVersion))
                    or (s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.FAILED
                        and (coalesce(s.explanationAttemptCount, 0) < :maxAttemptCount
                             or s.explanationStatusChangedAt < :failedRetryBefore))
                    or (s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.GENERATING
                        and s.explanationStatusChangedAt < :staleBefore))
            """)
    int claimExplanationGeneration(@Param("choiceSetUuid") UUID choiceSetUuid,
                                   @Param("promptVersion") int promptVersion,
                                   @Param("maxAttemptCount") int maxAttemptCount,
                                   @Param("staleBefore") LocalDateTime staleBefore,
                                   @Param("failedRetryBefore") LocalDateTime failedRetryBefore,
                                   @Param("now") LocalDateTime now);

    /** 해설 저장 > READY (해설 컬럼만 갱신, 소비 시각 등 다른 컬럼 덮어쓰기 방지) */
    @Modifying
    @Transactional
    @Query("""
            update QuestionChoiceSet s
               set s.explanationJson = :explanationJson,
                   s.explanationPromptVersion = :promptVersion,
                   s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.READY,
                   s.explanationStatusChangedAt = :now
             where s.choiceSetUuid = :choiceSetUuid
            """)
    int saveReadyExplanation(@Param("choiceSetUuid") UUID choiceSetUuid,
                             @Param("explanationJson") String explanationJson,
                             @Param("promptVersion") int promptVersion,
                             @Param("now") LocalDateTime now);

    /**
     * 생성 실패 기록 > FAILED (옛 해설 JSON 은 지우지 않음, 조회는 옛 해설이라도 계속 보여 줌)
     * 재시도는 시도 횟수 상한까지 (낡은 READY 에서 시작해도 실패가 이어지면 상한에서 멈춤)
     */
    @Modifying
    @Transactional
    @Query("""
            update QuestionChoiceSet s
               set s.explanationStatus = com.passql.question.constant.ChoiceExplanationStatus.FAILED,
                   s.explanationStatusChangedAt = :now
             where s.choiceSetUuid = :choiceSetUuid
            """)
    int markExplanationFailed(@Param("choiceSetUuid") UUID choiceSetUuid, @Param("now") LocalDateTime now);
    /**
     * 모의고사 출제 가능 세트 기준 (#866, 단일 원본): 활성 문제 + OK 세트 + 보기 N개 + 정답 1개
     * + (개념형 또는 샌드박스 검증 통과 또는 관리자 고정 출처)
     */
    String MOCK_EXAM_ELIGIBLE_SET_QUERY = """
            SELECT cs FROM QuestionChoiceSet cs, Question q
            WHERE q.questionUuid = cs.questionUuid AND q.isActive = true AND cs.status = :okStatus
              AND (q.executionMode = :conceptMode OR cs.sandboxValidationPassed = true OR cs.source IN :curatedSources)
              AND (SELECT COUNT(i) FROM QuestionChoiceSetItem i WHERE i.choiceSetUuid = cs.choiceSetUuid) = :choiceCount
              AND (SELECT COUNT(i) FROM QuestionChoiceSetItem i
                   WHERE i.choiceSetUuid = cs.choiceSetUuid AND i.isCorrect = true) = 1
            """;

    /** 모의고사 출제 가능 세트 전체 (자동 구성·출제 가능 문제 수) */
    @Query(MOCK_EXAM_ELIGIBLE_SET_QUERY)
    List<QuestionChoiceSet> findMockExamEligibleSets(@Param("okStatus") ChoiceSetStatus okStatus,
                                                     @Param("conceptMode") ExecutionMode conceptMode,
                                                     @Param("curatedSources") Collection<ChoiceSetSource> curatedSources,
                                                     @Param("choiceCount") long choiceCount);

    /** 주어진 세트 중 모의고사 출제 가능 세트 (공개 검사·문항 교체) */
    @Query(MOCK_EXAM_ELIGIBLE_SET_QUERY + " AND cs.choiceSetUuid IN :choiceSetUuids")
    List<QuestionChoiceSet> findMockExamEligibleSetsAmong(@Param("okStatus") ChoiceSetStatus okStatus,
                                                          @Param("conceptMode") ExecutionMode conceptMode,
                                                          @Param("curatedSources") Collection<ChoiceSetSource> curatedSources,
                                                          @Param("choiceCount") long choiceCount,
                                                          @Param("choiceSetUuids") Collection<UUID> choiceSetUuids);

    /** 주어진 문제의 모의고사 출제 가능 세트 (기출 회차 구성, #1079) */
    @Query(MOCK_EXAM_ELIGIBLE_SET_QUERY + " AND cs.questionUuid IN :questionUuids")
    List<QuestionChoiceSet> findMockExamEligibleSetsOfQuestions(@Param("okStatus") ChoiceSetStatus okStatus,
                                                                @Param("conceptMode") ExecutionMode conceptMode,
                                                                @Param("curatedSources") Collection<ChoiceSetSource> curatedSources,
                                                                @Param("choiceCount") long choiceCount,
                                                                @Param("questionUuids") Collection<UUID> questionUuids);

    /** 형식 점검 대상 세트 (#905): 지정 상태 + (고정 출처 또는 재사용 풀), 회원별 일회성 AI 세트는 제외 */
    @Query("""
            select cs from QuestionChoiceSet cs
             where cs.status = :status and (cs.source in :sharedSources or cs.isReusable = true)
            """)
    List<QuestionChoiceSet> findSharedSetsForFormatAudit(@Param("status") ChoiceSetStatus status,
                                                         @Param("sharedSources") Collection<ChoiceSetSource> sharedSources);
}
