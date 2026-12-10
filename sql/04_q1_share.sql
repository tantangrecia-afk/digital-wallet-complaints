SELECT issue,
       COUNT(DISTINCT complaint_id) AS complaints,
       ROUND(100 * COUNT(DISTINCT complaint_id) / SUM(COUNT(DISTINCT complaint_id)) OVER (), 1) AS share_pct
FROM analysis_work.wallet_complaints_analysis
WHERE date_received BETWEEN '2025-11-01' AND '2026-10-31'
GROUP BY issue
ORDER BY complaints DESC;	