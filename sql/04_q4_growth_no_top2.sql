SELECT issue,
       COUNT(DISTINCT CASE WHEN date_received BETWEEN '2024-11-01' AND '2025-10-31'
                           THEN complaint_id END) AS previous_year,
       COUNT(DISTINCT CASE WHEN date_received BETWEEN '2025-11-01' AND '2026-10-31'
                           THEN complaint_id END) AS latest_year,
       ROUND(100 * 
		   COUNT(DISTINCT CASE WHEN date_received BETWEEN '2025-11-01' AND '2026-10-31' THEN complaint_id END) 
           / SUM(COUNT(DISTINCT CASE WHEN date_received BETWEEN '2025-11-01' AND '2026-10-31'THEN complaint_id END)) 
           OVER (), 1) AS share_pct,
       ROUND(100 * (
           COUNT(DISTINCT CASE WHEN date_received BETWEEN '2025-11-01' AND '2026-10-31' THEN complaint_id END)
         - COUNT(DISTINCT CASE WHEN date_received BETWEEN '2024-11-01' AND '2025-10-31'
                           THEN complaint_id END) 
       ) / COUNT(DISTINCT CASE WHEN date_received BETWEEN '2024-11-01' AND '2025-10-31'
                           THEN complaint_id END) , 1) AS growth_pct
FROM analysis_work.wallet_complaints_analysis
WHERE company NOT IN ('PAYPAL HOLDINGS, INC', 'BLOCK, INC.')
GROUP BY issue
ORDER BY latest_year DESC;