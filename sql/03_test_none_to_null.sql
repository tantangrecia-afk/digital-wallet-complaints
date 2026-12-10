SELECT state, NULLIF(state, 'None') AS clean_state
FROM analysis_work.wallet_complaints_raw
WHERE state IN ('None', 'NY')
LIMIT 50;