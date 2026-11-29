package com.passql.common.util;

import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.time.LocalDate;
import java.util.UUID;

/**
 * Redis 시간 창 카운터: 1 증가 + 첫 증가 때 만료 설정 (분당·하루 요청 한도 공통)
 * Redis 장애(DataAccessException)는 호출부가 잡아 한도 검사를 건너뜀
 */
@Component
@RequiredArgsConstructor
public class RedisWindowCounter {

    private static final Duration DAY_WINDOW = Duration.ofDays(1);

    private final StringRedisTemplate stringRedisTemplate;

    /** 카운터 1 증가 > 증가 후 값 (처음이면 window 만료, Redis 응답 없으면 0) */
    public long increment(String key, Duration window) {
        Long count = stringRedisTemplate.opsForValue().increment(key);
        if (count != null && count == 1L) {
            stringRedisTemplate.expire(key, window);
        }
        return count == null ? 0L : count;
    }

    /** 회원 하루 카운터 1 증가: {keyPrefix}{member}:{yyyy-MM-dd} (서비스 시간대 날짜, 하루 만료) */
    public long incrementToday(String keyPrefix, UUID memberUuid) {
        return increment(keyPrefix + memberUuid + ":" + LocalDate.now(ServiceTimeZone.ZONE), DAY_WINDOW);
    }
}
