package com.passql.submission.service;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.passql.submission.dto.ProgressResponse;
import org.springframework.stereotype.Component;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;

import java.time.Duration;
import java.util.UUID;
import java.util.function.Function;

/**
 * 회원 진척도 인메모리 캐시 (서버 1대 기준): 회원 UUID > /api/progress 응답, 60초 뒤 다시 집계
 * 제출 저장 시 커밋 뒤 비움 (집계 쿼리 8개를 화면 진입마다 돌리지 않게)
 */
@Component
public class MemberProgressCache {

    // 진척도 보관 시간 (초)
    private static final Duration PROGRESS_TIME_TO_LIVE = Duration.ofSeconds(60);
    // 동시에 보관할 회원 수
    private static final long MAXIMUM_CACHED_MEMBER_COUNT = 10_000;

    private final Cache<UUID, ProgressResponse> progressByMemberUuid = Caffeine.newBuilder()
            .maximumSize(MAXIMUM_CACHED_MEMBER_COUNT)
            .expireAfterWrite(PROGRESS_TIME_TO_LIVE)
            .build();

    /** 캐시 우선, 없으면 집계 후 보관 (집계 예외는 보관하지 않음) */
    public ProgressResponse get(UUID memberUuid, Function<UUID, ProgressResponse> progressLoader) {
        return progressByMemberUuid.get(memberUuid, progressLoader);
    }

    /** 회원 진척도 비우기 (트랜잭션 안이면 커밋 뒤, 밖이면 즉시) */
    public void evictAfterCommit(UUID memberUuid) {
        if (!TransactionSynchronizationManager.isSynchronizationActive()) {
            progressByMemberUuid.invalidate(memberUuid);
            return;
        }
        TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronization() {
            @Override
            public void afterCommit() {
                progressByMemberUuid.invalidate(memberUuid);
            }
        });
    }
}
