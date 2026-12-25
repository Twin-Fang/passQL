package com.passql.application.service;

import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.function.Supplier;

/** 회원 SQL 실행: 회원당 동시 실행 수 제한 (서버 메모리 기준) */
@Component
public class MemberSqlExecutionSlots {

    static final int MAX_CONCURRENT_PER_MEMBER = 2;

    private final Map<UUID, Integer> runningCountByMember = new ConcurrentHashMap<>();

    /** 자리 확인 > 실행 > 반납 (성공·실패 공통), 한도를 넘으면 기다리지 않고 거절 */
    public <T> T run(UUID memberUuid, Supplier<T> execution) {
        int runningCount = runningCountByMember.merge(memberUuid, 1, Integer::sum);
        try {
            if (runningCount > MAX_CONCURRENT_PER_MEMBER) {
                throw new CustomException(ErrorCode.RATE_LIMITED);
            }
            return execution.get();
        } finally {
            runningCountByMember.computeIfPresent(memberUuid, (key, count) -> count > 1 ? count - 1 : null);
        }
    }
}
