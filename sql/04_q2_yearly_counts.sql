SELECT issue,
       COUNT(DISTINCT CASE WHEN date_received BETWEEN '2024-11-01' AND '2025-10-31'
                           THEN complaint_id END) AS previous_year,
       COUNT(DISTINCT CASE WHEN date_received BETWEEN '2025-11-01' AND '2026-10-31'
                           THEN complaint_id END) AS latest_year
FROM analysis_work.wallet_complaints_analysis
GROUP BY issue
ORDER BY latest_year DESC;