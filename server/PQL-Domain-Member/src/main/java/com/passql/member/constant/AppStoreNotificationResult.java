package com.passql.member.constant;

/**
 * App Store 서버 알림 처리 결과 (app_store_notification_log.handling_result, #1032)
 * 환불 취소 결과는 reversal_result 칸에 저장 (옛 서버로 되돌려도 handling_result 를 읽을 수 있게, #1405)
 * 환불 요청 3종: CONSUMPTION_REQUEST 수신 > 접수만, 소비 정보 응답 성공, 응답 실패
 */
public enum AppStoreNotificationResult {

    REVOKED("회수"),
    NO_VERIFIED_PURCHASE("기록 없음·이미 회수"),
    IGNORED("무시"),
    VERIFICATION_FAILED("서명 검증 실패"),
    REFUND_REQUESTED("환불 요청 접수"),
    CONSUMPTION_SENT("환불 요청 접수 · 소비 정보 보냄"),
    CONSUMPTION_FAILED("환불 요청 접수 · 소비 정보 실패"),
    RESTORED("환불 취소 · 이용권 복원"),
    REVERSAL_RECORDED("환불 취소 · 되살릴 것 없음"),
    RESTORED_NO_MEMBER("환불 취소 · 탈퇴 회원 (확인 필요)"),
    REVERSAL_ADMIN_REVOKED("환불 취소 · 관리자 회수라 확인 필요"),
    REVERSAL_UNKNOWN_SOURCE("환불 취소 · 회수 경로 몰라 확인 필요"),
    REVERSAL_OUTDATED("환불 취소 · 마지막 환불보다 옛 알림이라 확인 필요");

    // 화면 표시 이름
    private final String label;

    AppStoreNotificationResult(String label) {
        this.label = label;
    }

    public String getLabel() {
        return label;
    }

    /** 환불 취소(REFUND_REVERSED) 결과 6종 여부 */
    public boolean isRefundReversal() {
        return this == RESTORED || this == REVERSAL_RECORDED || this == RESTORED_NO_MEMBER
            || this == REVERSAL_ADMIN_REVOKED || this == REVERSAL_UNKNOWN_SOURCE || this == REVERSAL_OUTDATED;
    }

    /** 환불 요청(CONSUMPTION_REQUEST) 결과 3종 여부 */
    public boolean isRefundRequest() {
        return this == REFUND_REQUESTED || this == CONSUMPTION_SENT || this == CONSUMPTION_FAILED;
    }
}
