package com.passql.application.billing.management;

import com.passql.application.billing.AppStoreBillingService;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.AdminRequestContext;
import com.passql.common.util.ServiceTimeZone;
import com.passql.member.constant.PurchaseStatus;
import com.passql.member.constant.StoreDisposalReason;
import com.passql.member.entity.AppStoreNotificationLog;
import com.passql.member.entity.EntitlementPurchase;
import com.passql.member.entity.StoreTransactionDisposal;
import com.passql.member.repository.AppStoreNotificationLogRepository;
import com.passql.member.repository.EntitlementPurchaseRepository;
import com.passql.member.repository.StoreTransactionDisposalRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

/** 관리자 "못 쓴 거래" (#1389): 정리 기록 조회, 지급·환불 상태 판정, 처리함 표시 (환불·지급 기능 없음) */
@Slf4j
@Service
@Transactional(readOnly = true)
public class AdminStoreDisposalService {

    // 환불 상태를 바꾸는 알림 유형: REFUND·REVOKE 환불·회수, REFUND_REVERSED 환불 취소
    private static final Set<String> REFUNDING_NOTIFICATION_TYPES = Set.of("REFUND", "REVOKE");
    private static final String REFUND_REVERSED_NOTIFICATION_TYPE = "REFUND_REVERSED";

    private static final DateTimeFormatter HANDLED_AT_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private final StoreTransactionDisposalRepository storeTransactionDisposalRepository;
    private final EntitlementPurchaseRepository entitlementPurchaseRepository;
    private final AppStoreNotificationLogRepository appStoreNotificationLogRepository;
    private final Clock clock;

    @Autowired
    public AdminStoreDisposalService(StoreTransactionDisposalRepository storeTransactionDisposalRepository,
                                     EntitlementPurchaseRepository entitlementPurchaseRepository,
                                     AppStoreNotificationLogRepository appStoreNotificationLogRepository) {
        this(storeTransactionDisposalRepository, entitlementPurchaseRepository, appStoreNotificationLogRepository,
            Clock.system(ServiceTimeZone.ZONE));
    }

    AdminStoreDisposalService(StoreTransactionDisposalRepository storeTransactionDisposalRepository,
                              EntitlementPurchaseRepository entitlementPurchaseRepository,
                              AppStoreNotificationLogRepository appStoreNotificationLogRepository, Clock clock) {
        this.storeTransactionDisposalRepository = storeTransactionDisposalRepository;
        this.entitlementPurchaseRepository = entitlementPurchaseRepository;
        this.appStoreNotificationLogRepository = appStoreNotificationLogRepository;
        this.clock = clock;
    }

    public AdminStoreDisposalPageResponse getDisposalPage(Pageable pageable) {
        Page<StoreTransactionDisposal> disposalPage = storeTransactionDisposalRepository.findAll(pageable);
        return new AdminStoreDisposalPageResponse(toResponses(disposalPage.getContent()),
            disposalPage.getNumber(), disposalPage.getSize(), disposalPage.getTotalElements(),
            disposalPage.getTotalPages());
    }

    /** 처리함 표시: 지급·환불된 거래는 400, 이미 표시된 거래는 409 (두 번 환불·지급 방지) */
    @Transactional
    public AdminStoreDisposalResponse markHandled(UUID storeTransactionDisposalUuid) {
        // 상태 확인
        StoreDisposalSettlement settlement = toResponses(List.of(findDisposal(storeTransactionDisposalUuid)))
            .getFirst().settlement();
        if (settlement != StoreDisposalSettlement.OPEN) {
            throw new CustomException(ErrorCode.INVALID_REQUEST, settlement == StoreDisposalSettlement.GRANTED
                ? "이용권이 이미 지급된 거래입니다" : "이미 환불된 거래입니다");
        }

        // 표시 전인 행만 갱신
        String adminUsername = AdminRequestContext.findAdminUsernameOrSystem();
        int updatedCount = storeTransactionDisposalRepository.markHandledIfUnhandled(
            storeTransactionDisposalUuid, LocalDateTime.now(clock), adminUsername);
        if (updatedCount == 0) {
            // 먼저 맡은 사람·시각 안내 (갱신 쿼리가 영속성 컨텍스트를 비워 최신 값을 읽음)
            StoreTransactionDisposal handled = findDisposal(storeTransactionDisposalUuid);
            throw new CustomException(ErrorCode.DATA_INTEGRITY_VIOLATION, "%s 님이 %s 에 이미 맡은 거래입니다"
                .formatted(handled.getHandledBy(), HANDLED_AT_FORMATTER.format(handled.getHandledAt())));
        }
        log.info("[billing] store disposal handled : disposal={}, admin={}", storeTransactionDisposalUuid, adminUsername);
        return toResponses(List.of(findDisposal(storeTransactionDisposalUuid))).getFirst();
    }

    private StoreTransactionDisposal findDisposal(UUID storeTransactionDisposalUuid) {
        return storeTransactionDisposalRepository.findById(storeTransactionDisposalUuid)
            .orElseThrow(() -> new CustomException(ErrorCode.INVALID_INPUT_VALUE, "unknown disposal"));
    }

    /** 원본 행 > 응답 (구매 기록·환불 알림을 한 번에 조회해 상태 판정) */
    private List<AdminStoreDisposalResponse> toResponses(List<StoreTransactionDisposal> disposals) {
        if (disposals.isEmpty()) {
            return List.of();
        }
        Set<String> transactionIds = disposals.stream()
            .map(StoreTransactionDisposal::getTransactionId)
            .collect(Collectors.toSet());
        Map<String, EntitlementPurchase> purchaseByToken = entitlementPurchaseRepository
            .findByPurchaseTokenIn(transactionIds.stream().map(AppStoreBillingService::toPurchaseToken).toList())
            .stream()
            .collect(Collectors.toMap(EntitlementPurchase::getPurchaseToken, Function.identity()));
        Map<String, Boolean> isRefundNotifiedByTransactionId = findRefundNotifications(transactionIds);

        return disposals.stream().map(disposal -> AdminStoreDisposalResponse.from(disposal, toSettlement(disposal,
                purchaseByToken.get(AppStoreBillingService.toPurchaseToken(disposal.getTransactionId())),
                isRefundNotifiedByTransactionId.get(disposal.getTransactionId()))))
            .toList();
    }

    /** 거래 ID별 환불 알림 상태(true 환불, false 환불 취소, 없음 null): 수신순 마지막 환불 관련 알림 기준 */
    private Map<String, Boolean> findRefundNotifications(Set<String> transactionIds) {
        Map<String, Boolean> isRefundedByTransactionId = new HashMap<>();
        // 재전송된 환불 취소는 첫 수신만 반영
        Set<String> seenReversalUuids = new HashSet<>();
        for (AppStoreNotificationLog notificationLog : appStoreNotificationLogRepository
            .findByTransactionIdInOrderByReceivedAtAsc(transactionIds)) {
            String notificationType = notificationLog.getNotificationType();
            if (notificationType == null) {
                continue;
            }
            if (REFUNDING_NOTIFICATION_TYPES.contains(notificationType)) {
                isRefundedByTransactionId.put(notificationLog.getTransactionId(), true);
            } else if (REFUND_REVERSED_NOTIFICATION_TYPE.equals(notificationType)
                && seenReversalUuids.add(notificationLog.getNotificationUuid())) {
                isRefundedByTransactionId.put(notificationLog.getTransactionId(), false);
            }
        }
        return isRefundedByTransactionId;
    }

    /** 환불(정리 사유·구매 기록·알림) > 지급(구매 기록·정리 사유) > 그 외 OPEN */
    private static StoreDisposalSettlement toSettlement(StoreTransactionDisposal disposal, EntitlementPurchase purchase,
                                                        Boolean isRefundNotified) {
        // 정리 사유가 환불이어도 이후 환불 취소 알림이 있으면 환불 아님 (#1405)
        boolean isRefunded = Boolean.TRUE.equals(isRefundNotified)
            || (disposal.getReason() == StoreDisposalReason.REFUNDED && !Boolean.FALSE.equals(isRefundNotified))
            || (purchase != null && purchase.getStatus() == PurchaseStatus.REVOKED);
        if (isRefunded) {
            return StoreDisposalSettlement.REFUNDED;
        }
        boolean isGranted = purchase != null || disposal.getReason() == StoreDisposalReason.ALREADY_APPLIED;
        return isGranted ? StoreDisposalSettlement.GRANTED : StoreDisposalSettlement.OPEN;
    }
}
