package com.passql.application.feedback;

import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.RedisWindowCounter;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataAccessException;
import org.springframework.stereotype.Component;

import java.util.UUID;

/**
 * 의견 전송 제한 (Redis): 회원당 하루 10건 (Asia/Seoul 날짜 기준)
 * 키: feedback:rate:day:{member}:{yyyy-MM-dd}, Redis 장애 시 전송은 막지 않음 (경고 로그)
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class FeedbackSubmitLimiter {

    // 하루 전송 한도
    static final int MAX_SUBMITS_PER_DAY = 10;
    private static final String DAY_KEY_PREFIX = "feedback:rate:day:";

    private final RedisWindowCounter redisWindowCounter;

    /** 전송 시도 1회 기록 > 하루 한도 초과면 429 FEEDBACK_DAILY_LIMIT_EXCEEDED */
    public void acquireSubmitPermit(UUID memberUuid) {
        try {
            long dayCount = redisWindowCounter.incrementToday(DAY_KEY_PREFIX, memberUuid);
            if (dayCount > MAX_SUBMITS_PER_DAY) {
                log.warn("[feedback submit] rejected 429 : daily limit, member={}", memberUuid);
                throw new CustomException(ErrorCode.FEEDBACK_DAILY_LIMIT_EXCEEDED);
            }
        } catch (DataAccessException e) {
            log.warn("[feedback submit] limiter skipped : redis unavailable, cause={}", e.getClass().getSimpleName());
        }
    }
}
