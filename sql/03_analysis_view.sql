CREATE VIEW analysis_work.wallet_complaints_analysis AS
SELECT complaint_id,
       issue,
       date_received,
       company_response,
       company
FROM analysis_work.wallet_complaints_clean;