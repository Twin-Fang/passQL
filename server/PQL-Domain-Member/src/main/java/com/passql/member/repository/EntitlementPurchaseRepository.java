package com.passql.member.repository;

import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.PurchaseStore;
import com.passql.member.entity.EntitlementPurchase;
import org.springframework.data.domain.Sort;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface EntitlementPurchaseRepository extends JpaRepository<EntitlementPurchase, UUID> {

    /** 구매 토큰으로 이력 조회 (재검증 시 중복 반영 확인) */
    Optional<EntitlementPurchase> findByPurchaseToken(String purchaseToken);

    /** 구매 토큰 여러 개의 이력 (관리자 못 쓴 거래의 지급·환불 상태) */
    List<EntitlementPurchase> findByPurchaseTokenIn(Collection<String> purchaseTokens);

    /** 주문 번호로 이력 조회 (환불 알림 대응) */
    Optional<EntitlementPurchase> findByOrderId(String orderId);

    /** 주문 번호로 잠금 조회 (App Store 회수·환불 취소가 같은 구매를 동시에 바꾸지 않게) */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT purchase FROM EntitlementPurchase purchase WHERE purchase.orderId = :orderId")
    Optional<EntitlementPurchase> findForUpdateByOrderId(@Param("orderId") String orderId);

    /**
     * 검증 완료 구매 저장 (토큰·주문 번호·PK 충돌 시 무시, 저장 건수 1 또는 0)
     * UNIQUE 위반 예외를 내지 않아 DB·Hibernate 오류 로그에 구매 토큰이 남지 않음
     * store·status 는 enum 이름, granted_days 는 이용권 일수
     * isConsumed: Play 는 false 로 시작(소모 후 표시), App Store 는 소모 개념이 없어 true
     * priceAmountMicros·currencyCode: 스토어가 알려 준 결제 금액(통화 단위 x 1,000,000)·통화, 모르면 null
     */
    @Modifying
    @Query(value = """
            INSERT INTO entitlement_purchase (entitlement_purchase_uuid, member_uuid, store, product_id, order_id,
                purchase_token, purchased_at, status, granted_expires_at, granted_days, is_consumed,
                price_amount_micros, currency_code,
                created_at, updated_at, created_by, updated_by)
            VALUES (:entitlementPurchaseUuid, :memberUuid, :store, :productId, :orderId,
                :purchaseToken, :purchasedAt, :status, :grantedExpiresAt, :grantedDays, :isConsumed,
                CAST(:priceAmountMicros AS BIGINT), CAST(:currencyCode AS VARCHAR(3)),
                :createdAt, :createdAt, :auditor, :auditor)
            ON CONFLICT DO NOTHING
            """, nativeQuery = true)
    int insertVerifiedIfAbsent(@Param("entitlementPurchaseUuid") UUID entitlementPurchaseUuid,
                               @Param("memberUuid") UUID memberUuid,
                               @Param("store") String store,
                               @Param("productId") String productId,
                               @Param("orderId") String orderId,
                               @Param("purchaseToken") String purchaseToken,
                               @Param("purchasedAt") LocalDateTime purchasedAt,
                               @Param("status") String status,
                               @Param("grantedExpiresAt") LocalDateTime grantedExpiresAt,
                               @Param("grantedDays") Integer grantedDays,
                               @Param("isConsumed") Boolean isConsumed,
                               @Param("createdAt") LocalDateTime createdAt,
                               @Param("auditor") String auditor,
                               @Param("priceAmountMicros") Long priceAmountMicros,
                               @Param("currencyCode") String currencyCode);

    /**
     * 프로 유효 회원(PRO, 만료 > now)의 스토어별 검증 구매 (Play 주문 환불 상태 확인 대상, #984)
     * 기간 제한 없음: 만료 전 회원이면 오래전 구매도 남은 기간에 기여할 수 있음
     */
    @Query("""
            SELECT purchase FROM EntitlementPurchase purchase
            WHERE purchase.store = :store
              AND purchase.status = com.passql.member.constant.PurchaseStatus.VERIFIED
              AND purchase.memberUuid IN (
                  SELECT entitlement.memberUuid FROM MemberEntitlement entitlement
                  WHERE entitlement.plan = com.passql.member.constant.MemberPlan.PRO
                    AND entitlement.expiresAt > :now)
            """)
    List<EntitlementPurchase> findVerifiedPurchasesOfActiveProMembers(@Param("store") PurchaseStore store,
                                                                      @Param("now") LocalDateTime now);

    /** 스토어·상태별 구매 중 purchasedAt 이후 구매 (App Store 환불 점검 대상, #1032) */
    List<EntitlementPurchase> findByStoreAndStatusAndPurchasedAtAfter(PurchaseStore store, PurchaseStatus status,
                                                                      LocalDateTime purchasedAt);

    /** 회원의 상태별 구매 이력 (환불 후 남은 유효 구매 재생으로 만료일 재계산) */
    List<EntitlementPurchase> findByMemberUuidAndStatus(UUID memberUuid, PurchaseStatus status);

    /** 회원의 상태별 가장 최근 구매 1건 (구매 시각 기준, 이용권 정보의 최근 구매일·주문 번호) */
    Optional<EntitlementPurchase> findFirstByMemberUuidAndStatusOrderByPurchasedAtDesc(UUID memberUuid,
                                                                                        PurchaseStatus status);

    /** 회원의 전체 구매 이력 (관리자 회원 상세) */
    List<EntitlementPurchase> findByMemberUuid(UUID memberUuid, Sort sort);
}
