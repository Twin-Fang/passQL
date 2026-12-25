package com.passql.application.billing.management;

import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.common.util.AdminRequestContext;
import com.passql.member.entity.StoreTransactionDisposal;
import com.passql.member.repository.StoreTransactionDisposalRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.LocalDateTime;
import java.util.UUID;

/** 관리자 "못 쓴 거래" (#1389): 정리 기록 조회, 처리함 표시 (환불·지급 기능 없음) */
@Slf4j
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class AdminStoreDisposalService {

    private final StoreTransactionDisposalRepository storeTransactionDisposalRepository;
    private final Clock clock;

    public AdminStoreDisposalPageResponse getDisposalPage(Pageable pageable) {
        Page<StoreTransactionDisposal> disposalPage = storeTransactionDisposalRepository.findAll(pageable);
        return new AdminStoreDisposalPageResponse(
            disposalPage.getContent().stream().map(AdminStoreDisposalResponse::from).toList(),
            disposalPage.getNumber(), disposalPage.getSize(), disposalPage.getTotalElements(),
            disposalPage.getTotalPages());
    }

    @Transactional
    public AdminStoreDisposalResponse markHandled(UUID storeTransactionDisposalUuid) {
        StoreTransactionDisposal disposal = storeTransactionDisposalRepository.findById(storeTransactionDisposalUuid)
            .orElseThrow(() -> new CustomException(ErrorCode.INVALID_INPUT_VALUE, "unknown disposal"));
        String adminUsername = AdminRequestContext.findAdminUsernameOrSystem();
        disposal.markHandled(adminUsername, LocalDateTime.now(clock));
        log.info("[billing] store disposal handled : disposal={}, admin={}",
            storeTransactionDisposalUuid, disposal.getHandledBy());
        return AdminStoreDisposalResponse.from(disposal);
    }
}
