SELECT UPPER(company) AS company_name,
       COUNT(DISTINCT CAST(company AS BINARY)) AS spellings
FROM analysis_work.wallet_complaints_raw
GROUP BY UPPER(company)
HAVING spellings > 1;