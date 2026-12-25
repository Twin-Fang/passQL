package com.passql.application.billing.management;

/** 정리 거래의 돈 상태: 처리함 표시는 OPEN 만 */
public enum StoreDisposalSettlement {
    // 지급도 환불도 안 됨 > 관리자 처리 대상
    OPEN,
    // 이용권이 이미 지급됨 > 할 일 없음
    GRANTED,
    // 이미 환불·회수됨 > 할 일 없음
    REFUNDED
}
