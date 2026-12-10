SELECT company_response,
      COUNT(DISTINCT(complaint_id)) AS response
FROM analysis_work.wallet_complaints_analysis
WHERE date_received BETWEEN '2025-11-01' AND '2026-10-31'
GROUP BY company_response
ORDER BY response DESC;