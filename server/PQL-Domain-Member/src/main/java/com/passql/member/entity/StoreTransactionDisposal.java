package com.passql.member.entity;

import com.passql.common.entity.BaseEntity;
import com.passql.member.constant.StoreDisposalReason;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * 지급 없이 끝낸 App Store 거래 기록 (#1389): 거래 1건당 1행, 관리자의 환불·지급 판단 근거
 * 계정은 회원 UUID 만 저장, 보관 기간은 결제 기록(entitlement_purchase)과 같음 (삭제하지 않음)
 */
@Entity
@Table(
    name = "store_transaction_disposal",
    uniqueConstraints = @UniqueConstraint(name = "uk_store_transaction_disposal_transaction_id", columnNames = "transaction_id")
)
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Builder
public class StoreTransactionDisposal extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(updatable = false, nullable = false)
    private UUID storeTransactionDisposalUuid;

    @Column(length = 100, nullable = false)
    private String transactionId;

    @Column(length = 100, nullable = false)
    private String productId;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private StoreDisposalReason reason;

    // 결제한 계정 (거래에 값이 없으면 null)
    private UUID purchaserMemberUuid;

    // 정리를 요청한 회원
    @Column(nullable = false)
    private UUID requesterMemberUuid;

    private LocalDateTime purchasedAt;

    private LocalDateTime revokedAt;

    // 결제 금액 (통화 단위 x 1,000,000, 모르면 null)
    private Long priceAmountMicros;

    @Column(length = 3)
    private String currencyCode;

    // 거래 환경 (Production, Sandbox)
    @Column(length = 20)
    private String environment;

    // 관리자가 "처리함"을 표시한 시각·아이디 (표시 전 null)
    private LocalDateTime handledAt;

    private String handledBy;

    /** 처리함 표시: 처음 한 번만 (먼저 표시한 사람·시각 유지) */
    public void markHandled(String adminUsername, LocalDateTime now) {
        if (handledAt != null) {
            return;
        }
        this.handledAt = now;
        this.handledBy = adminUsername;
    }
}
