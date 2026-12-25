package com.passql.member.repository;

import com.passql.member.entity.StoreTransactionDisposal;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.UUID;

public interface StoreTransactionDisposalRepository extends JpaRepository<StoreTransactionDisposal, UUID> {

    boolean existsByTransactionId(String transactionId);

    /** 처리함 표시: 표시 전인 행만 (동시 요청은 한쪽만 1건, 나머지 0건) */
    @Modifying(clearAutomatically = true)
    @Query("""
            UPDATE StoreTransactionDisposal disposal
            SET disposal.handledAt = :handledAt, disposal.handledBy = :handledBy
            WHERE disposal.storeTransactionDisposalUuid = :disposalUuid AND disposal.handledAt IS NULL
            """)
    int markHandledIfUnhandled(@Param("disposalUuid") UUID disposalUuid,
                               @Param("handledAt") LocalDateTime handledAt,
                               @Param("handledBy") String handledBy);
}
