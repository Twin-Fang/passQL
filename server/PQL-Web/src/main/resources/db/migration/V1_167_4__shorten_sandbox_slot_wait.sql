-- 샌드박스 자리 대기: 기본값 60초를 그대로 쓰는 경우만 5초로
UPDATE app_setting SET value_text = '5' WHERE setting_key = 'sandbox.pool.wait_seconds' AND value_text = '60';
