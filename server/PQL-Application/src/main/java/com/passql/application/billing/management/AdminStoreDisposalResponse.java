package com.passql.application.billing.management;

import com.passql.member.constant.StoreDisposalReason;
import com.passql.member.entity.StoreTransactionDisposal;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * 관리자 "못 쓴 거래" 1건
 *
 * @param maskedTransactionId 거래 번호 (가운데 가림, 결제 목록과 같은 기준)
 * @param amount              결제 금액 (통화 단위, 모르면 null)
 * @param purchaserMemberUuid 결제한 계정 (거래에 값이 없으면 null)
 * @param requesterMemberUuid 정리를 요청한 계정
 * @param settlement          지급·환불 상태 (조회 시점 판정)
 */
public record AdminStoreDisposalResponse(UUID storeTransactionDisposalUuid, String maskedTransactionId, String productId,
                                         LocalDateTime purchasedAt, Double amount, String currencyCode,
                                         StoreDisposalReason reason, String environment, UUID purchaserMemberUuid,
                                         UUID requesterMemberUuid, LocalDateTime createdAt, LocalDateTime handledAt,
                                         String handledBy, StoreDisposalSettlement settlement) {

    // 금액 micros > 통화 단위
    private static final double MICROS_PER_CURRENCY_UNIT = 1_000_000d;

    static AdminStoreDisposalResponse from(StoreTransactionDisposal disposal, StoreDisposalSettlement settlement) {
        Long priceAmountMicros = disposal.getPriceAmountMicros();
        return new AdminStoreDisposalResponse(disposal.getStoreTransactionDisposalUuid(),
            AdminPurchaseListService.maskOrderId(disposal.getTransactionId()), disposal.getProductId(),
            disposal.getPurchasedAt(), priceAmountMicros == null ? null : priceAmountMicros / MICROS_PER_CURRENCY_UNIT,
            disposal.getCurrencyCode(), disposal.getReason(), disposal.getEnvironment(),
            disposal.getPurchaserMemberUuid(), disposal.getRequesterMemberUuid(), disposal.getCreatedAt(),
            disposal.getHandledAt(), disposal.getHandledBy(), settlement);
    }
}
