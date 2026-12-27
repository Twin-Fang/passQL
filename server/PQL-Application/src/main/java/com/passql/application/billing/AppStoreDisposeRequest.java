package com.passql.application.billing;

import jakarta.validation.constraints.NotBlank;

/**
 * App Store 거래 정리 문의 요청
 *
 * @param signedTransaction StoreKit 2 거래 JWS (민감값·로그 금지)
 */
public record AppStoreDisposeRequest(@NotBlank String signedTransaction) {
}
