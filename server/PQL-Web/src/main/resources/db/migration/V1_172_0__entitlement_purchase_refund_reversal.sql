-- App Store 환불 취소 반영 (#1405): 받은 시각, 되살린 일수, 회수 경로, 알림 기록의 환불 취소 결과
ALTER TABLE entitlement_purchase ADD COLUMN IF NOT EXISTS refund_reversed_at TIMESTAMP(6);
ALTER TABLE entitlement_purchase ADD COLUMN IF NOT EXISTS restored_days INTEGER;
ALTER TABLE entitlement_purchase ADD COLUMN IF NOT EXISTS revoke_source VARCHAR(20);
ALTER TABLE app_store_notification_log ADD COLUMN IF NOT EXISTS reversal_result VARCHAR(30);
