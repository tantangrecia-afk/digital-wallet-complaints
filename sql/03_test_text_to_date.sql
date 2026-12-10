SELECT date_received,
       CAST(LEFT(date_received,10) AS DATE) AS date
FROM analysis_work.wallet_complaints_raw
LIMIT 50; 	