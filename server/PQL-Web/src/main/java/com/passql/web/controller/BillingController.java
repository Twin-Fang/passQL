package com.passql.web.controller;

import com.passql.application.billing.AppStoreBillingService;
import com.passql.application.billing.AppStoreDisposeRequest;
import com.passql.application.billing.AppStoreDisposeResponse;
import com.passql.application.billing.AppStoreNotificationRequest;
import com.passql.application.billing.AppStoreNotificationService;
import com.passql.application.billing.AppStoreTransactionDisposalService;
import com.passql.application.billing.AppStoreVerifyRequest;
import com.passql.application.billing.PlayBillingService;
import com.passql.application.billing.PlayVerifyRequest;
import com.passql.application.entitlement.MemberPlanResponse;
import com.passql.member.auth.presentation.annotation.AuthMember;
import com.passql.member.auth.presentation.security.LoginMember;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/billing")
@RequiredArgsConstructor
public class BillingController implements BillingControllerDocs {

    private final PlayBillingService playBillingService;
    private final AppStoreBillingService appStoreBillingService;
    private final AppStoreNotificationService appStoreNotificationService;
    private final AppStoreTransactionDisposalService appStoreTransactionDisposalService;

    // Play 구매 확인 > 등급 부여·소모 > 내 등급
    @PostMapping("/play/verify")
    public MemberPlanResponse verifyPlayPurchase(
        @AuthMember LoginMember loginMember,
        @Valid @RequestBody PlayVerifyRequest request
    ) {
        return playBillingService.verify(loginMember.memberUuid(), request);
    }

    // App Store 구매 확인 > 등급 부여 > 내 등급
    @PostMapping("/app-store/verify")
    public MemberPlanResponse verifyAppStorePurchase(
        @AuthMember LoginMember loginMember,
        @Valid @RequestBody AppStoreVerifyRequest request
    ) {
        return appStoreBillingService.verify(loginMember.memberUuid(), request);
    }

    // App Store 거래 정리 문의 > 끝내도 되는 거래면 기록 후 true (#1389)
    @PostMapping("/app-store/dispose")
    public AppStoreDisposeResponse disposeAppStoreTransaction(
        @AuthMember LoginMember loginMember,
        @Valid @RequestBody AppStoreDisposeRequest request
    ) {
        return appStoreTransactionDisposalService.dispose(loginMember.memberUuid(), request);
    }

    // App Store 서버 알림 V2 수신 (인증 없음, Apple 서명으로 검증) > 환불·회수·환불 요청 반영, 수신 기록 (#1032)
    @PostMapping("/app-store/notifications")
    public void receiveAppStoreNotification(@Valid @RequestBody AppStoreNotificationRequest request) {
        appStoreNotificationService.handleNotification(request);
    }
}
