-- 정리 거래 처리 표시 (#1389): 누가 언제 "처리함"을 눌렀는지
ALTER TABLE store_transaction_disposal ADD COLUMN IF NOT EXISTS handled_at TIMESTAMP(6);
ALTER TABLE store_transaction_disposal ADD COLUMN IF NOT EXISTS handled_by VARCHAR(255);
