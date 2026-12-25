package com.passql.application.billing;

import com.passql.application.entitlement.EntitlementPurchaseRevoker;
import com.passql.application.entitlement.EntitlementPurchaseRevoker.RevocationResult;
import com.passql.common.util.ServiceTimeZone;
import com.passql.member.constant.AppStoreNotificationResult;
import com.passql.member.constant.MemberStatus;
import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.PurchaseStore;
import com.passql.member.entity.EntitlementPurchase;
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
    private final MemberRepository memberRepository;
    private final Clock clock;

    @Autowired
    public AppStoreRefundReversalService(EntitlementPurchaseRepository entitlementPurchaseRepository,
                                         EntitlementPurchaseRevoker entitlementPurchaseRevoker,
                                         MemberRepository memberRepository) {
        this(entitlementPurchaseRepository, entitlementPurchaseRevoker, memberRepository,
            Clock.system(ServiceTimeZone.ZONE));
    }

    AppStoreRefundReversalService(EntitlementPurchaseRepository entitlementPurchaseRepository,
                                  EntitlementPurchaseRevoker entitlementPurchaseRevoker,
                                  MemberRepository memberRepository, Clock clock) {
        this.entitlementPurchaseRepository = entitlementPurchaseRepository;
        this.entitlementPurchaseRevoker = entitlementPurchaseRevoker;
        this.memberRepository = memberRepository;
        this.clock = clock;
    }

    /** 환불 취소 1건: 구매 기록 확인 > 회수 상태면 되살림 > 등급 재계산 (같은 알림 반복 안전) */
    @Transactional
    public AppStoreNotificationResult reverseRefund(String transactionId) {
        EntitlementPurchase purchase = entitlementPurchaseRepository.findByOrderId(transactionId)
            .filter(found -> found.getStore() == PurchaseStore.APP_STORE)
            .orElse(null);
        if (purchase == null) {
            log.info("[billing] app store refund reversal ignored : transaction={}, no purchase", transactionId);
            return AppStoreNotificationResult.NO_VERIFIED_PURCHASE;
        }
        // 회수 전(환불 알림이 늦게 오는 경우) 또는 이미 되살림 > 시각만 남김
        LocalDateTime now = LocalDateTime.now(clock);
        if (purchase.getStatus() != PurchaseStatus.REVOKED) {
            purchase.markRefundReversed(now);
            log.info("[billing] app store refund reversal recorded : transaction={}, nothing to restore", transactionId);
            return AppStoreNotificationResult.REVERSAL_RECORDED;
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
