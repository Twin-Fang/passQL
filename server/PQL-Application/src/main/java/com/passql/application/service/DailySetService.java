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

    private final DailySetSubmissionRepository dailySetSubmissionRepository;
    private final MemberRepository memberRepository;
    private final SubmissionRepository submissionRepository;
    private final DailyChallengeRepository dailyChallengeRepository;

    @Transactional
    public DailySetCompleteResponse complete(UUID memberUuid, DailySetCompleteRequest request) {
        LocalDate today = LocalDate.now();

        // 중복 제출 방어 — DB unique 제약 이전에 애플리케이션 레벨에서 먼저 차단
        if (dailySetSubmissionRepository.existsByMemberUuidAndChallengeDate(memberUuid, today)) {
            throw new CustomException(ErrorCode.DAILY_SET_ALREADY_COMPLETED);
        }

        // 클라이언트가 보낸 점수는 믿지 않고, 이 세션에서 실제로 채점된 제출 기록으로 서버가 계산한다.
        int correctCount = countVerifiedCorrect(memberUuid, request.sessionUuid(), today);

        DailySetSubmission mySubmission;
        try {
            mySubmission = dailySetSubmissionRepository.saveAndFlush(
                    DailySetSubmission.builder()
                            .memberUuid(memberUuid)
                            .challengeDate(today)
                            .correctCount(correctCount)
                            .completedAt(LocalDateTime.now())
                            .build());
        } catch (DataIntegrityViolationException e) {
            // 동시 요청으로 unique 제약 위반 — 중복 제출로 처리
            throw new CustomException(ErrorCode.DAILY_SET_ALREADY_COMPLETED);
        }

        // 제출자의 현재 순위 (1부터) + 순위 대상 전체 인원 (전체 기록을 읽지 않고 COUNT 2회)
        int rank = calculateRank(mySubmission);
        int participantCount = (int) dailySetSubmissionRepository.countVisible(today, MemberStatus.WITHDRAWN);

        MemberActivityLogger.recordDailySetCompleted(memberUuid, correctCount, rank);
        return new DailySetCompleteResponse(correctCount, rank, participantCount);
    }

    /**
     * 오늘의 세트 점수: 오늘 세트 문제 전체 > 문제별 오늘 첫 제출(세션 무관)로 채점
     * - 이어 풀기(#566)로 세션이 나뉘어도 앞 세션에서 푼 문제까지 점수에 들어간다.
     * - 오늘 세트에 없는 문제나 다른 회원의 세션은 세지 않는다.
     * - 같은 문제는 오늘 첫 제출만 인정한다(맞을 때까지 반복 제출, 앱 재실행으로 새 세션 만들어 다시 풀기 방지, #561).
     * - 이 세션에 인정할 제출이 하나도 없으면 완료로 볼 수 없다.
     */
    private int countVerifiedCorrect(UUID memberUuid, UUID sessionUuid, LocalDate today) {
        if (sessionUuid == null) {
            throw new CustomException(ErrorCode.INVALID_REQUEST);
        }
        Set<UUID> todaysQuestions = dailyChallengeRepository
                .findByChallengeDateOrderBySortOrderAsc(today).stream()
                .map(DailyChallenge::getQuestionUuid)
                .collect(Collectors.toSet());

        Map<UUID, Submission> firstByQuestion = new LinkedHashMap<>();
        for (Submission s : submissionRepository
                .findByMemberUuidAndSessionUuidOrderBySubmittedAtAsc(memberUuid, sessionUuid)) {
            if (todaysQuestions.contains(s.getQuestionUuid())) {
                firstByQuestion.putIfAbsent(s.getQuestionUuid(), s);
            }
        }
        if (firstByQuestion.isEmpty()) {
            throw new CustomException(ErrorCode.INVALID_REQUEST);
        }

        // 문제별 오늘 첫 제출 (세션 무관, 시간순 첫 건) > 조회에 빠진 문제는 이 세션 첫 제출로 보충
        Map<UUID, Submission> firstTodayByQuestion = new HashMap<>();
        for (Submission s : submissionRepository
                .findByMemberUuidAndQuestionUuidInAndSubmittedAtGreaterThanEqualOrderBySubmittedAtAsc(
                        memberUuid, todaysQuestions, today.atStartOfDay())) {
            firstTodayByQuestion.putIfAbsent(s.getQuestionUuid(), s);
        }
        firstByQuestion.forEach(firstTodayByQuestion::putIfAbsent);
        return (int) firstTodayByQuestion.values().stream().filter(Submission::getIsCorrect).count();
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
