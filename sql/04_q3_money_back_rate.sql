SELECT issue,
       COUNT(DISTINCT CASE WHEN company_response = 'Closed with monetary relief'
                           THEN complaint_id END) AS money_back,
       COUNT(DISTINCT CASE WHEN company_response LIKE 'Closed with%'
                           THEN complaint_id END) AS closed,
       ROUND(100 * COUNT(DISTINCT CASE WHEN company_response = 'Closed with monetary relief'
                           THEN complaint_id END) / COUNT(DISTINCT CASE WHEN company_response LIKE 'Closed with%'
                           THEN complaint_id END), 1) AS money_back_pct
FROM analysis_work.wallet_complaints_analysis
WHERE date_received BETWEEN '2025-11-01' AND '2026-10-31'
GROUP BY issue
ORDER BY money_back_pct DESC;