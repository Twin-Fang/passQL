package com.passql.member.constant;

/** 앱이 스토어 거래를 지급 없이 끝내도 되는 사유 3가지 */
public enum StoreDisposalReason {
    // 서명 거래에 환불·회수 시각이 있음
    REFUNDED,
    // 거래의 계정(appAccountToken)이 탈퇴했거나 없음
    ACCOUNT_GONE,
    // 같은 거래 ID 가 이미 이용권으로 반영된 기록이 있음
    ALREADY_APPLIED
}
