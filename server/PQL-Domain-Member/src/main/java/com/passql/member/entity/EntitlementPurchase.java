package com.passql.member.entity;

import com.passql.common.entity.BaseEntity;
import com.passql.member.constant.PurchaseRevokeSource;
import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.PurchaseStore;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * 스토어 구매 이력: 구매 1건당 1행, orderId·purchaseToken 중복 불가 (같은 구매의 재반영 차단)
 * 구매 토큰은 로그에 남기지 않음
 */
@Entity
@Table(
    name = "entitlement_purchase",
    indexes = @Index(name = "idx_entitlement_purchase_member", columnList = "member_uuid"),
    uniqueConstraints = {
        @UniqueConstraint(name = "uk_entitlement_purchase_order_id", columnNames = "order_id"),
        @UniqueConstraint(name = "uk_entitlement_purchase_purchase_token", columnNames = "purchase_token")
    }
)
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class EntitlementPurchase extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(updatable = false, nullable = false)
    private UUID entitlementPurchaseUuid;

    @Column(nullable = false)
    private UUID memberUuid;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private PurchaseStore store;

    @Column(length = 100, nullable = false)
    private String productId;

    @Column(length = 100, nullable = false)
    private String orderId;

    @Column(columnDefinition = "TEXT", nullable = false)
    private String purchaseToken;

    @Column(nullable = false)
    private LocalDateTime purchasedAt;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private PurchaseStatus status;

    // 이 구매로 부여한 프로 만료 시각
    private LocalDateTime grantedExpiresAt;

    // 이 구매로 더한 이용 일수 (PassProduct 일수, #576 회차 패스 옛 행은 null)
    private Integer grantedDays;

    // 결제 금액 (통화 단위 x 1,000,000, 스토어가 알려 준 값만 저장, 모르면 null)
    private Long priceAmountMicros;

    // 결제 통화 (ISO 4217 예: KRW, 모르면 null)
    @Column(length = 3)
    private String currencyCode;

    // 스토어 소모(consume) 완료 여부: 검증만 되고 소모 전이면 false (소모 재시도 대상)
    @Column(nullable = false)
    private Boolean isConsumed = false;

    // 회수(REVOKED) 시각 (환불 알림·환불 점검·관리자 회수 공통, 회수 전 null, #1032)
    private LocalDateTime revokedAt;

    // 회수 경로 (회수 전·되살린 뒤·이 칸이 생기기 전 회수는 null, #1405)
    @Enumerated(EnumType.STRING)
    @Column(length = 20)
    private PurchaseRevokeSource revokeSource;

    /** 검증 완료 구매 생성 (소모 전 상태, grantedDays 는 옛 회차 패스면 null) */
    public static EntitlementPurchase verified(UUID memberUuid, PurchaseStore store, String productId, String orderId,
                                               String purchaseToken, LocalDateTime purchasedAt,
                                               LocalDateTime grantedExpiresAt, Integer grantedDays) {
        EntitlementPurchase purchase = new EntitlementPurchase();
        purchase.memberUuid = memberUuid;
        purchase.store = store;
        purchase.productId = productId;
        purchase.orderId = orderId;
        purchase.purchaseToken = purchaseToken;
        purchase.purchasedAt = purchasedAt;
        purchase.status = PurchaseStatus.VERIFIED;
        purchase.grantedExpiresAt = grantedExpiresAt;
        purchase.grantedDays = grantedDays;
        return purchase;
    }

    // Apple 환불 취소(REFUND_REVERSED)를 받은 시각 (받은 적 없으면 null, #1405)
    private LocalDateTime refundReversedAt;

    // 환불 취소로 되살린 일수: 회수로 못 쓴 일수를 환불 취소 시각부터 다시 셈 (되살린 적 없으면 null)
    private Integer restoredDays;

    /** 환불 취소 수신 표시 (회수 전이어도 남김: 늦게 온 환불 알림을 거름) */
    public void markRefundReversed(LocalDateTime reversedAt) {
        // 되살린 구매는 이용 시작 기준이라 처음 시각 유지
        if (restoredDays == null) {
            this.refundReversedAt = reversedAt;
        }
    }

    /** 환불 취소 > 회수 해제: 못 쓴 일수를 [reversedAt] 부터 다시 */
    public void restore(LocalDateTime reversedAt, int days) {
        this.status = PurchaseStatus.VERIFIED;
        this.revokedAt = null;
        this.revokeSource = null;
        this.refundReversedAt = reversedAt;
        this.restoredDays = days;
    }

    /** 환불 등으로 회수 표시 + 회수 시각·경로 */
    public void markRevoked(LocalDateTime revokedAt, PurchaseRevokeSource source) {
        this.revokeSource = source;
        this.status = PurchaseStatus.REVOKED;
        this.revokedAt = revokedAt;
    }

    /** 스토어 소모 완료 표시 */
    public void markConsumed() {
        this.isConsumed = true;
    }
}
