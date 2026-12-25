-- App Store 환불 취소 반영 (#1405): 받은 시각, 되살린 일수
ALTER TABLE entitlement_purchase ADD COLUMN IF NOT EXISTS refund_reversed_at TIMESTAMP(6);
ALTER TABLE entitlement_purchase ADD COLUMN IF NOT EXISTS restored_days INTEGER;
