package com.passql.application.billing;

import com.passql.member.constant.PassProduct;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.ServiceTimeZone;
import com.passql.member.constant.MemberStatus;
import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.StoreDisposalReason;
import com.passql.member.entity.StoreTransactionDisposal;
import com.passql.member.repository.EntitlementPurchaseRepository;
import com.passql.member.repository.MemberRepository;
import com.passql.member.repository.StoreTransactionDisposalRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataAccessException;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * 끝낼 수 없는 App Store 거래 정리 (#1389): 서명 검증 > 사유 판정 > 기록 저장 > "끝내도 됨" 응답
 * 사유 3개(환불·회수, 결제 계정 없음, 이미 반영)에 해당하고 기록이 저장됐을 때만 true. 이용권은 지급하지 않음
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AppStoreTransactionDisposalService {

    private final AppStoreSignedDataVerifier appStoreSignedDataVerifier;
    private final EntitlementPurchaseRepository entitlementPurchaseRepository;
    private final MemberRepository memberRepository;
    private final StoreTransactionDisposalRepository storeTransactionDisposalRepository;

    public AppStoreDisposeResponse dispose(UUID memberUuid, AppStoreDisposeRequest request) {
        // 요청 검증 (서명·번들·환경, 판매 상품, 상품 유형)
        AppStoreTransaction transaction = appStoreSignedDataVerifier.verifyTransaction(request.signedTransaction());
        assertPassTransaction(memberUuid, transaction);

        // 사유 판정 (없으면 거래를 남김)
        StoreDisposalReason reason = findDisposalReason(transaction);
        if (reason == null) {
            return AppStoreDisposeResponse.keep();
        }

        // 기록 저장 (실패하면 거래를 남김)
        if (!saveDisposal(memberUuid, transaction, reason)) {
            return AppStoreDisposeResponse.keep();
        }
        log.info("[billing] app store transaction disposable : member={}, transaction={}, reason={}",
            memberUuid, transaction.transactionId(), reason);
        return new AppStoreDisposeResponse(true, reason);
    }

    /** 판매 상품이고 번들·유형이 맞는 거래만 (아니면 400) */
    private static void assertPassTransaction(UUID memberUuid, AppStoreTransaction transaction) {
        PassProduct passProduct = PassProduct.fromProductId(transaction.productId()).orElse(null);
        String mismatchReason = passProduct == null
            ? "unknown product"
            : AppStoreBillingService.findTransactionMismatchReason(passProduct, transaction);
        if (mismatchReason != null) {
            log.info("[billing] app store dispose rejected 400 : {}, member={}", mismatchReason, memberUuid);
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE);
        }
    }

    /** 환불·회수(서명 거래 값) > 이미 반영(같은 거래 ID 의 VERIFIED 기록) > 결제 계정 없음, 해당 없으면 null */
    private StoreDisposalReason findDisposalReason(AppStoreTransaction transaction) {
        if (transaction.revokedAt() != null) {
            return StoreDisposalReason.REFUNDED;
        }
        boolean isAlreadyApplied = entitlementPurchaseRepository
            .findByPurchaseToken(AppStoreBillingService.toPurchaseToken(transaction.transactionId()))
            .filter(purchase -> purchase.getStatus() == PurchaseStatus.VERIFIED)
            .isPresent();
        if (isAlreadyApplied) {
            return StoreDisposalReason.ALREADY_APPLIED;
        }
        return isAccountGone(transaction.appAccountToken()) ? StoreDisposalReason.ACCOUNT_GONE : null;
    }

    /** 계정 값이 있고 그 회원이 없거나 탈퇴 (값이 없으면 판단 불가) */
    private boolean isAccountGone(UUID appAccountToken) {
        return appAccountToken != null && memberRepository.findById(appAccountToken)
            .map(member -> member.getStatus() == MemberStatus.WITHDRAWN)
            .orElse(true);
    }

    private boolean saveDisposal(UUID memberUuid, AppStoreTransaction transaction, StoreDisposalReason reason) {
        StorePrice price = transaction.price();
        try {
            // 이미 기록된 거래는 다시 저장하지 않음 (동시 요청의 유니크 충돌은 아래 실패 처리 > 다음에 다시)
            if (!storeTransactionDisposalRepository.existsByTransactionId(transaction.transactionId())) {
                storeTransactionDisposalRepository.saveAndFlush(StoreTransactionDisposal.builder()
                    .transactionId(transaction.transactionId())
                    .productId(transaction.productId())
                    .reason(reason)
                    .purchaserMemberUuid(transaction.appAccountToken())
                    .requesterMemberUuid(memberUuid)
                    .purchasedAt(toServiceTime(transaction.purchasedAt()))
                    .revokedAt(toServiceTime(transaction.revokedAt()))
                    .priceAmountMicros(price != null ? price.amountMicros() : null)
                    .currencyCode(price != null ? price.currencyCode() : null)
                    .environment(transaction.environment())
                    .build());
            }
            return true;
        } catch (DataAccessException exception) {
            log.error("[billing] app store dispose record failed : member={}, transaction={}, error={}",
                memberUuid, transaction.transactionId(), exception.getClass().getSimpleName());
            return false;
        }
    }

    private static LocalDateTime toServiceTime(Instant instant) {
        return instant != null ? LocalDateTime.ofInstant(instant, ServiceTimeZone.ZONE) : null;
    }
}
