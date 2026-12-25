package com.passql.application.billing;

import com.passql.member.constant.StoreDisposalReason;

/**
 * App Store 거래 정리 문의 결과
 *
 * @param isFinishable 앱이 거래를 끝내도(finish) 되는지
 * @param reason       끝내도 되는 사유 (안 되면 null)
 */
public record AppStoreDisposeResponse(boolean isFinishable, StoreDisposalReason reason) {

    static AppStoreDisposeResponse keep() {
        return new AppStoreDisposeResponse(false, null);
    }
}
