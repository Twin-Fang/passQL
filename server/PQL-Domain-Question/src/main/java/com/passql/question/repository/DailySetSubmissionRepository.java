package com.passql.question.repository;

import com.passql.member.constant.MemberStatus;
import com.passql.question.entity.DailySetSubmission;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface DailySetSubmissionRepository extends JpaRepository<DailySetSubmission, UUID> {

    Optional<DailySetSubmission> findByMemberUuidAndChallengeDate(UUID memberUuid, LocalDate challengeDate);

    boolean existsByMemberUuidAndChallengeDate(UUID memberUuid, LocalDate challengeDate);

    /** 회원의 기간 [from, to] 완료 기록 (날짜별 무료 한도 보너스 판정용) */
    List<DailySetSubmission> findByMemberUuidAndChallengeDateBetween(UUID memberUuid, LocalDate from, LocalDate to);

    // 순위 대상: 회원 행이 있고 상태가 excludedStatus(탈퇴)가 아닌 기록 (#377)

    /** 순위 상위 N명: 정답 수 내림차순 > 완료 시각 오름차순 (닉네임 함께, 회원 조회 없이) */
    @Query("""
            SELECT s.memberUuid AS memberUuid, m.nickname AS nickname, s.correctCount AS correctCount
            FROM DailySetSubmission s JOIN Member m ON m.memberUuid = s.memberUuid
            WHERE s.challengeDate = :date AND m.status <> :excludedStatus
            ORDER BY s.correctCount DESC, s.completedAt ASC
            """)
    List<DailySetLeaderboardRow> findVisibleTopRows(@Param("date") LocalDate date,
                                                    @Param("excludedStatus") MemberStatus excludedStatus, Pageable pageable);

    /** 순위 대상 전체 인원 */
    @Query("""
            SELECT COUNT(s) FROM DailySetSubmission s JOIN Member m ON m.memberUuid = s.memberUuid
            WHERE s.challengeDate = :date AND m.status <> :excludedStatus
            """)
    long countVisible(@Param("date") LocalDate date, @Param("excludedStatus") MemberStatus excludedStatus);

    /** 내 앞 순위 인원: 정답 수가 더 많거나, 같으면 먼저 완료 (내 순위 = 값 + 1) */
    @Query("""
            SELECT COUNT(s) FROM DailySetSubmission s JOIN Member m ON m.memberUuid = s.memberUuid
            WHERE s.challengeDate = :date AND m.status <> :excludedStatus
              AND (s.correctCount > :correctCount OR (s.correctCount = :correctCount AND s.completedAt < :completedAt))
            """)
    long countVisibleRankedAhead(@Param("date") LocalDate date, @Param("excludedStatus") MemberStatus excludedStatus,
                                 @Param("correctCount") int correctCount, @Param("completedAt") LocalDateTime completedAt);
}
