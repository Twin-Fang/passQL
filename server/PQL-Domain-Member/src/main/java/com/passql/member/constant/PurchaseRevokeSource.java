package com.passql.member.constant;

/**
 * 구매 회수 경로 (entitlement_purchase.revoke_source, #1405)
 * App Store 환불 취소는 APP_STORE_REFUND 로 회수한 구매만 자동으로 되살림
 */
public enum PurchaseRevokeSource {

    APP_STORE_REFUND,
    PLAY_REFUND,
    ADMIN
}
