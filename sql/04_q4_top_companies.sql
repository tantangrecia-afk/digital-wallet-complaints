SELECT company,
      COUNT(DISTINCT(complaint_id)) AS company_complaints
FROM analysis_work.wallet_complaints_analysis
WHERE date_received BETWEEN '2025-11-01' AND '2026-10-31'
GROUP BY company
ORDER BY company_complaints DESC
LIMIT 5;