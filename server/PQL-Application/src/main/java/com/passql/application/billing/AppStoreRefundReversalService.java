package com.passql.application.billing;

import com.passql.application.entitlement.EntitlementPurchaseRevoker;
import com.passql.application.entitlement.EntitlementPurchaseRevoker.RevocationResult;
import com.passql.common.util.ServiceTimeZone;
import com.passql.member.constant.AppStoreNotificationResult;
import com.passql.member.constant.MemberStatus;
import com.passql.member.constant.PurchaseRevokeSource;
import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.PurchaseStore;
import com.passql.member.entity.AppStoreNotificationLog;
import com.passql.member.entity.EntitlementPurchase;
import com.passql.member.repository.AppStoreNotificationLogRepository;
import com.passql.member.repository.EntitlementPurchaseRepository;
import com.passql.member.repository.MemberRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.Duration;
import java.time.LocalDateTime;

/**
 * App Store 환불 취소(REFUND_REVERSED) 반영 (#1405): 회수한 구매를 되살리고 못 쓴 일수를 다시 줌
 * Apple 안내: 환불로 회수한 것이 있으면 다시 돌려줘야 함
 */
@Slf4j
@Service
public class AppStoreRefundReversalService {

    private final EntitlementPurchaseRepository entitlementPurchaseRepository;
    private final EntitlementPurchaseRevoker entitlementPurchaseRevoker;
    private final AppStoreNotificationLogRepository appStoreNotificationLogRepository;
    private final MemberRepository memberRepository;
    private final Clock clock;

    @Autowired
    public AppStoreRefundReversalService(EntitlementPurchaseRepository entitlementPurchaseRepository,
                                         EntitlementPurchaseRevoker entitlementPurchaseRevoker,
                                         MemberRepository memberRepository,
                                         AppStoreNotificationLogRepository appStoreNotificationLogRepository) {
        this(entitlementPurchaseRepository, entitlementPurchaseRevoker, memberRepository,
            appStoreNotificationLogRepository, Clock.system(ServiceTimeZone.ZONE));
    }

    AppStoreRefundReversalService(EntitlementPurchaseRepository entitlementPurchaseRepository,
                                  EntitlementPurchaseRevoker entitlementPurchaseRevoker,
                                  MemberRepository memberRepository,
                                  AppStoreNotificationLogRepository appStoreNotificationLogRepository, Clock clock) {
        this.entitlementPurchaseRepository = entitlementPurchaseRepository;
        this.entitlementPurchaseRevoker = entitlementPurchaseRevoker;
        this.memberRepository = memberRepository;
        this.appStoreNotificationLogRepository = appStoreNotificationLogRepository;
        this.clock = clock;
    }

    /**
     * 환불 취소 알림 1건: 처리 > 수신 기록 (한 트랜잭션, 실패하면 둘 다 취소)
     * 거래 있는 알림만 받음
     */
    @Transactional
    public AppStoreNotificationResult reverseRefund(AppStoreNotification notification) {
        AppStoreTransaction transaction = notification.transaction();
        AppStoreNotificationResult handlingResult = applyReversal(notification, transaction.transactionId());
        appStoreNotificationLogRepository.save(AppStoreNotificationLog.of(notification.notificationUuid(),
            notification.notificationType(), notification.subtype(), transaction.transactionId(),
            transaction.environment(), handlingResult, LocalDateTime.now(clock)));
        return handlingResult;
    }

    /** 구매 기록 확인 > 처리한 알림·옛 알림 거름 > 회수 상태면 되살림 > 등급 재계산 */
    private AppStoreNotificationResult applyReversal(AppStoreNotification notification, String transactionId) {
        EntitlementPurchase purchase = entitlementPurchaseRepository.findForUpdateByOrderId(transactionId)
            .filter(found -> found.getStore() == PurchaseStore.APP_STORE)
            .orElse(null);
        if (purchase == null) {
            log.info("[billing] app store refund reversal ignored : transaction={}, no purchase", transactionId);
            return AppStoreNotificationResult.NO_VERIFIED_PURCHASE;
        }
        // 이미 처리한 알림의 재전송 (구매 행 잠금 뒤에 확인 > 동시에 와도 한 번)
        if (appStoreNotificationLogRepository
            .existsByNotificationUuidAndReversalResultIsNotNull(notification.notificationUuid())) {
            log.info("[billing] app store refund reversal ignored : transaction={}, notification already handled",
                transactionId);
            return AppStoreNotificationResult.IGNORED;
        }
        // 회수 전(환불 알림이 늦게 오는 경우) 또는 이미 되살림 > 시각만 남김
        LocalDateTime now = LocalDateTime.now(clock);
        if (purchase.getStatus() != PurchaseStatus.REVOKED) {
            purchase.markRefundReversed(now);
            log.info("[billing] app store refund reversal recorded : transaction={}, nothing to restore", transactionId);
            return AppStoreNotificationResult.REVERSAL_RECORDED;
        }

        // 마지막 환불 회수보다 먼저 서명된 취소 > 어느 환불의 취소인지 알 수 없음
        if (isSignedBeforeRevocation(notification, purchase)) {
            log.warn("[billing] app store refund reversal needs review : member={}, transaction={}, older than revocation",
                purchase.getMemberUuid(), transactionId);
            return AppStoreNotificationResult.REVERSAL_OUTDATED;
        }
        // 환불 알림·점검이 회수한 구매만 자동 복원 (관리자 회수·경로 모름은 사람이 확인)
        if (purchase.getRevokeSource() != PurchaseRevokeSource.APP_STORE_REFUND && !isRevokedByRefundNotification(purchase)) {
            AppStoreNotificationResult reviewResult = purchase.getRevokeSource() == PurchaseRevokeSource.ADMIN
                ? AppStoreNotificationResult.REVERSAL_ADMIN_REVOKED : AppStoreNotificationResult.REVERSAL_UNKNOWN_SOURCE;
            purchase.markRefundReversed(now);
            log.warn("[billing] app store refund reversal needs review : member={}, transaction={}, source={}",
                purchase.getMemberUuid(), transactionId, purchase.getRevokeSource());
            return reviewResult;
        }

        purchase.restore(now, countLostDays(purchase));
        boolean isMemberGone = memberRepository.findById(purchase.getMemberUuid())
            .map(member -> member.getStatus() == MemberStatus.WITHDRAWN)
            .orElse(true);
        if (isMemberGone) {
            log.warn("[billing] app store refund reversed for gone member : member={}, transaction={}",
                purchase.getMemberUuid(), transactionId);
            return AppStoreNotificationResult.RESTORED_NO_MEMBER;
        }
        // 이용 기간이 끝난 뒤의 환불이었으면 다시 줄 일수 없음 > 구매 기록만 되살림
        if (purchase.getRestoredDays() == 0) {
            log.info("[billing] app store refund reversed : member={}, transaction={}, no days lost",
                purchase.getMemberUuid(), transactionId);
            return AppStoreNotificationResult.REVERSAL_RECORDED;
        }
        RevocationResult recalculation = entitlementPurchaseRevoker.recalculateAfterRestore(purchase, now);
        log.info("[billing] app store refund reversed : member={}, transaction={}, days={}, {}, expires {} -> {}",
            purchase.getMemberUuid(), transactionId, purchase.getRestoredDays(), recalculation.kind(),
            recalculation.beforeExpiresAt(), recalculation.afterExpiresAt());
        return AppStoreNotificationResult.RESTORED;
    }

    /** 알림 서명 시각이 회수 시각보다 앞섬 (서비스 시간대 비교) */
    private static boolean isSignedBeforeRevocation(AppStoreNotification notification, EntitlementPurchase purchase) {
        return notification.signedAt() != null && purchase.getRevokedAt() != null
            && LocalDateTime.ofInstant(notification.signedAt(), ServiceTimeZone.ZONE).isBefore(purchase.getRevokedAt());
    }

    /** 경로 칸이 없던 때의 회수: 환불 알림의 회수 기록이 있고 그 뒤 되살린 적 없음 */
    private boolean isRevokedByRefundNotification(EntitlementPurchase purchase) {
        return purchase.getRevokeSource() == null && purchase.getRefundReversedAt() == null
            && appStoreNotificationLogRepository.existsByTransactionIdAndHandlingResult(
                purchase.getOrderId(), AppStoreNotificationResult.REVOKED);
    }

    /** 회수로 못 쓴 일수: 부여 만료일 - 회수 시각 (올림, 0 이상 이 구매의 일수 이하) */
    private static int countLostDays(EntitlementPurchase purchase) {
        Integer purchasedDays = purchase.getRestoredDays() != null
            ? purchase.getRestoredDays() : purchase.getGrantedDays();
        LocalDateTime grantedExpiresAt = purchase.getRestoredDays() != null
            ? purchase.getRefundReversedAt().plusDays(purchase.getRestoredDays())
            : purchase.getGrantedExpiresAt();
        if (purchasedDays == null || grantedExpiresAt == null || purchase.getRevokedAt() == null) {
            return 0;
        }
        long lostSeconds = Duration.between(purchase.getRevokedAt(), grantedExpiresAt).getSeconds();
        long lostDays = Math.ceilDiv(lostSeconds, Duration.ofDays(1).getSeconds());
        return (int) Math.clamp(lostDays, 0, purchasedDays);
    }
}
