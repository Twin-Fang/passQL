-- 지급 없이 끝낸 App Store 거래 기록 (#1389): 관리자의 환불·지급 판단 근거, 보관은 결제 기록과 같음(삭제 없음)
CREATE TABLE IF NOT EXISTS store_transaction_disposal (
    store_transaction_disposal_uuid UUID PRIMARY KEY,
    transaction_id                  VARCHAR(100) NOT NULL,
    product_id                      VARCHAR(100) NOT NULL,
    reason                          VARCHAR(20)  NOT NULL,
    purchaser_member_uuid           UUID,
    requester_member_uuid           UUID         NOT NULL,
    purchased_at                    TIMESTAMP(6),
    revoked_at                      TIMESTAMP(6),
    price_amount_micros             BIGINT,
    currency_code                   VARCHAR(3),
    environment                     VARCHAR(20),
    created_at                      TIMESTAMP(6),
    updated_at                      TIMESTAMP(6),
    created_by                      VARCHAR(255),
    updated_by                      VARCHAR(255),
    CONSTRAINT uk_store_transaction_disposal_transaction_id UNIQUE (transaction_id)
);
