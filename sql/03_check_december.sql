SELECT COUNT(*)
FROM analysis_work.wallet_complaints_raw
WHERE CAST(LEFT(date_received, 10) AS DATE) >= '2026-12-01';