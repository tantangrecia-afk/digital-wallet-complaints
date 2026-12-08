CREATE TABLE analysis_work.wallet_complaints_clean AS
SELECT CAST(LEFT(date_received, 10) AS DATE) AS date_received,
       CAST(LEFT(date_sent_to_company, 10) AS DATE) AS date_sent_to_company,
       UPPER(company) AS company,
       issue,
       complaint_id,
       submitted_via,
       company_response,
       timely_response,
       NULLIF(state, 'None') AS state,
	   NULLIF(zip_code, 'None') AS zip_code,
       NULLIF(tags, 'None') AS tags,
       NULLIF(company_public_response, 'None') AS company_public_response
FROM analysis_work.wallet_complaints_raw
WHERE CAST(LEFT(date_received, 10) AS DATE) < '2026-11-01';