SELECT COUNT(*)
FROM analysis_work.wallet_complaints_raw
WHERE CAST(LEFT(date_received, 10) AS DATE) BETWEEN '2026-11-01' AND '2026-11-30';