package com.passql.application.service;

import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.MemberActivityLogger;
import com.passql.member.constant.MemberStatus;
import com.passql.member.entity.Member;
import com.passql.member.repository.MemberRepository;
import com.passql.question.dto.DailySetCompleteRequest;
import com.passql.question.dto.DailySetCompleteResponse;
import com.passql.question.dto.LeaderboardEntry;
import com.passql.question.dto.LeaderboardResponse;
import com.passql.question.entity.DailySetSubmission;
import com.passql.question.entity.DailyChallenge;
import com.passql.question.repository.DailyChallengeRepository;
import com.passql.question.repository.DailySetLeaderboardRow;
import com.passql.question.repository.DailySetSubmissionRepository;
import com.passql.submission.entity.Submission;
import com.passql.submission.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class DailySetService {

    // 순위 화면에 보이는 상위 인원 (전체 기록을 읽지 않게, 내 순위는 따로 계산)
    static final int LEADERBOARD_TOP_COUNT = 100;
    // 닉네임 없는 회원 표시
    private static final String UNKNOWN_NICKNAME = "알 수 없음";
    // 완료 등록을 받는 지난 날 수 (전날까지, 자정을 넘겨 끝낸 세트 #1347)
    private static final int COMPLETABLE_PAST_DAYS = 1;

    private final DailySetSubmissionRepository dailySetSubmissionRepository;
    private final MemberRepository memberRepository;
    private final SubmissionRepository submissionRepository;
    private final DailyChallengeRepository dailyChallengeRepository;

    @Transactional
    public DailySetCompleteResponse complete(UUID memberUuid, DailySetCompleteRequest request) {
        LocalDate challengeDate = resolveChallengeDate(memberUuid, request, LocalDate.now());

        // 중복 제출 방어 — DB unique 제약 이전에 애플리케이션 레벨에서 먼저 차단
        if (dailySetSubmissionRepository.existsByMemberUuidAndChallengeDate(memberUuid, challengeDate)) {
            throw new CustomException(ErrorCode.DAILY_SET_ALREADY_COMPLETED);
        }

        // 클라이언트가 보낸 점수는 믿지 않고, 이 세션에서 실제로 채점된 제출 기록으로 서버가 계산한다.
        int correctCount = countVerifiedCorrect(memberUuid, request.sessionUuid(), challengeDate);

        DailySetSubmission mySubmission;
        try {
            mySubmission = dailySetSubmissionRepository.saveAndFlush(
                    DailySetSubmission.builder()
                            .memberUuid(memberUuid)
                            .challengeDate(challengeDate)
                            .correctCount(correctCount)
                            .completedAt(LocalDateTime.now())
                            .build());
        } catch (DataIntegrityViolationException e) {
            // 동시 요청으로 unique 제약 위반 — 중복 제출로 처리
            throw new CustomException(ErrorCode.DAILY_SET_ALREADY_COMPLETED);
        }

        // 제출자의 현재 순위 (1부터) + 순위 대상 전체 인원 (전체 기록을 읽지 않고 COUNT 2회)
        int rank = calculateRank(mySubmission);
        int participantCount = (int) dailySetSubmissionRepository.countVisible(challengeDate, MemberStatus.WITHDRAWN);

        MemberActivityLogger.recordDailySetCompleted(memberUuid, correctCount, rank);
        return new DailySetCompleteResponse(correctCount, rank, participantCount);
    }

    /**
     * 완료를 등록할 세트 날짜
     * - 앱이 보낸 날짜: 오늘 또는 전날만 (미래·오래된 날짜 거절)
     * - 날짜 없는 옛 앱: 세션 제출이 전날 세트에 더 많이 속하면 전날, 그 외 오늘
     */
    private LocalDate resolveChallengeDate(UUID memberUuid, DailySetCompleteRequest request, LocalDate today) {
        LocalDate requestedDate = request.challengeDate();
        if (requestedDate != null) {
            if (requestedDate.isAfter(today) || requestedDate.isBefore(today.minusDays(COMPLETABLE_PAST_DAYS))) {
                throw new CustomException(ErrorCode.INVALID_REQUEST);
            }
            return requestedDate;
        }
        if (request.sessionUuid() == null) {
            return today;
        }
        Set<UUID> solvedQuestions = submissionRepository
                .findByMemberUuidAndSessionUuidOrderBySubmittedAtAsc(memberUuid, request.sessionUuid()).stream()
                .map(Submission::getQuestionUuid)
                .collect(Collectors.toSet());
        LocalDate yesterday = today.minusDays(COMPLETABLE_PAST_DAYS);
        return countAssigned(solvedQuestions, yesterday) > countAssigned(solvedQuestions, today) ? yesterday : today;
    }

    /** 문제 중 그 날짜 세트에 속한 수 */
    private long countAssigned(Set<UUID> questionUuids, LocalDate date) {
        return dailyChallengeRepository.findByChallengeDateOrderBySortOrderAsc(date).stream()
                .filter(challenge -> questionUuids.contains(challenge.getQuestionUuid()))
                .count();
    }

    /**
     * 세트 점수: 그 날짜 세트 문제 전체 > 문제별 그 날짜 이후 첫 제출(세션 무관)로 채점
     * - 이어 풀기(#566)로 세션이 나뉘어도 앞 세션에서 푼 문제까지 점수에 들어간다.
     * - 그 세트에 없는 문제나 다른 회원의 세션은 세지 않는다.
     * - 같은 문제는 오늘 첫 제출만 인정한다(맞을 때까지 반복 제출, 앱 재실행으로 새 세션 만들어 다시 풀기 방지, #561).
     * - 이 세션에 인정할 제출이 하나도 없으면 완료로 볼 수 없다.
     */
    private int countVerifiedCorrect(UUID memberUuid, UUID sessionUuid, LocalDate challengeDate) {
        if (sessionUuid == null) {
            throw new CustomException(ErrorCode.INVALID_REQUEST);
        }
        Set<UUID> setQuestions = dailyChallengeRepository
                .findByChallengeDateOrderBySortOrderAsc(challengeDate).stream()
                .map(DailyChallenge::getQuestionUuid)
                .collect(Collectors.toSet());

        Map<UUID, Submission> firstByQuestion = new LinkedHashMap<>();
        for (Submission s : submissionRepository
                .findByMemberUuidAndSessionUuidOrderBySubmittedAtAsc(memberUuid, sessionUuid)) {
            if (setQuestions.contains(s.getQuestionUuid())) {
                firstByQuestion.putIfAbsent(s.getQuestionUuid(), s);
            }
        }
        if (firstByQuestion.isEmpty()) {
            throw new CustomException(ErrorCode.INVALID_REQUEST);
        }

        // 문제별 세트 날짜 이후 첫 제출 (세션 무관, 시간순 첫 건) > 조회에 빠진 문제는 이 세션 첫 제출로 보충
        Map<UUID, Submission> firstSinceSetDateByQuestion = new HashMap<>();
        for (Submission s : submissionRepository
                .findByMemberUuidAndQuestionUuidInAndSubmittedAtGreaterThanEqualOrderBySubmittedAtAsc(
                        memberUuid, setQuestions, challengeDate.atStartOfDay())) {
            firstSinceSetDateByQuestion.putIfAbsent(s.getQuestionUuid(), s);
        }
        firstByQuestion.forEach(firstSinceSetDateByQuestion::putIfAbsent);
        return (int) firstSinceSetDateByQuestion.values().stream().filter(Submission::getIsCorrect).count();
    }

    /**
     * 오늘의 세트 순위: 상위 100명 (닉네임 함께 조회) + 내 기록 (상위 밖이면 순위 계산 쿼리 1회) + 전체 인원 COUNT 1회
     * 탈퇴한 회원(또는 회원 정보가 없는 기록)은 제외 (#377, 탈퇴 안내대로 익명 닉네임으로도 노출하지 않음)
     */
    public LeaderboardResponse getLeaderboard(UUID memberUuid) {
        LocalDate today = LocalDate.now();
        List<DailySetLeaderboardRow> topRows = dailySetSubmissionRepository.findVisibleTopRows(
                today, MemberStatus.WITHDRAWN, PageRequest.of(0, LEADERBOARD_TOP_COUNT));

        List<LeaderboardEntry> entries = new ArrayList<>();
        LeaderboardEntry myEntry = null;
        for (int index = 0; index < topRows.size(); index++) {
            DailySetLeaderboardRow row = topRows.get(index);
            LeaderboardEntry entry = new LeaderboardEntry(index + 1, toDisplayNickname(row.getNickname()), row.getCorrectCount());
            entries.add(entry);
            if (row.getMemberUuid().equals(memberUuid)) {
                myEntry = entry;
            }
        }
        if (myEntry == null && memberUuid != null) {
            myEntry = findMyEntryOutsideTop(memberUuid, today);
        }
        int totalParticipants = (int) dailySetSubmissionRepository.countVisible(today, MemberStatus.WITHDRAWN);
        return new LeaderboardResponse(today, entries, myEntry, totalParticipants);
    }

    /** 상위 밖 내 기록 > 순위 항목 (기록 없음·탈퇴 회원이면 null) */
    private LeaderboardEntry findMyEntryOutsideTop(UUID memberUuid, LocalDate today) {
        Optional<DailySetSubmission> mySubmission = dailySetSubmissionRepository.findByMemberUuidAndChallengeDate(memberUuid, today);
        Optional<Member> member = memberRepository.findById(memberUuid)
                .filter(foundMember -> foundMember.getStatus() != MemberStatus.WITHDRAWN);
        if (mySubmission.isEmpty() || member.isEmpty()) {
            return null;
        }
        return new LeaderboardEntry(calculateRank(mySubmission.get()), toDisplayNickname(member.get().getNickname()),
                mySubmission.get().getCorrectCount());
    }

    /** 내 순위 (1부터): 정답 수가 더 많거나 같은 점수에 먼저 완료한 인원 + 1 */
    private int calculateRank(DailySetSubmission submission) {
        return (int) dailySetSubmissionRepository.countVisibleRankedAhead(submission.getChallengeDate(), MemberStatus.WITHDRAWN,
                submission.getCorrectCount(), submission.getCompletedAt()) + 1;
    }

    private static String toDisplayNickname(String nickname) {
        return nickname == null ? UNKNOWN_NICKNAME : nickname;
    }
}
