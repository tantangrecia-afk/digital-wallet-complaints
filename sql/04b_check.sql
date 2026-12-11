-- [Q0_totals]
SELECT COUNT(*) n, COUNT(DISTINCT complaint_id) d,
 SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') latest,
 SUM(date_received>='2024-11-01' AND date_received<'2025-11-01') prev,
 MIN(date_received) mn, MAX(date_received) mx FROM analysis_work.wallet_complaints_analysis;
-- [Q1_2_issue]
SELECT issue,
 SUM(date_received>='2024-11-01' AND date_received<'2025-11-01') prev,
 SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') latest,
 ROUND(100*SUM(date_received>='2025-11-01' AND date_received<'2026-11-01')/(SELECT SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') FROM analysis_work.wallet_complaints_analysis),2) share,
 ROUND(100*(SUM(date_received>='2025-11-01' AND date_received<'2026-11-01')/SUM(date_received>='2024-11-01' AND date_received<'2025-11-01')-1),2) growth,
 SUM(MONTH(date_received)<>1 AND date_received>='2024-11-01' AND date_received<'2025-11-01') prev_nojan,
 SUM(MONTH(date_received)<>1 AND date_received>='2025-11-01' AND date_received<'2026-11-01') latest_nojan,
 ROUND(100*(SUM(MONTH(date_received)<>1 AND date_received>='2025-11-01' AND date_received<'2026-11-01')/SUM(MONTH(date_received)<>1 AND date_received>='2024-11-01' AND date_received<'2025-11-01')-1),2) growth_nojan,
 SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND company_response='Closed with monetary relief') mb,
 SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND company_response LIKE 'Closed%') cl,
 ROUND(100*SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND company_response='Closed with monetary relief')/SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND company_response LIKE 'Closed%'),2) mbrate
FROM analysis_work.wallet_complaints_analysis GROUP BY issue ORDER BY latest DESC;
-- [Q3_resp]
SELECT company_response, SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') n FROM analysis_work.wallet_complaints_analysis GROUP BY 1 ORDER BY 2 DESC;
-- [Q3_overall]
SELECT SUM(company_response='Closed with monetary relief') mb, SUM(company_response LIKE 'Closed%') cl, ROUND(100*SUM(company_response='Closed with monetary relief')/SUM(company_response LIKE 'Closed%'),2) r, SUM(company_response NOT LIKE 'Closed%') excluded
FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-11-01' AND date_received<'2026-11-01';
-- [Q4_companies]
SELECT company, COUNT(*) n, ROUND(100*COUNT(*)/(SELECT COUNT(*) FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-11-01' AND date_received<'2026-11-01'),2) share
FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-11-01' AND date_received<'2026-11-01' GROUP BY 1 ORDER BY 2 DESC LIMIT 6;
-- [Q4_notop2]
SELECT issue,
 SUM(date_received>='2024-11-01' AND date_received<'2025-11-01') prev,
 SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') latest,
 ROUND(100*SUM(date_received>='2025-11-01' AND date_received<'2026-11-01')/(SELECT SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') FROM analysis_work.wallet_complaints_analysis WHERE company NOT IN ('PAYPAL HOLDINGS, INC','BLOCK, INC.')),2) share,
 ROUND(100*(SUM(date_received>='2025-11-01' AND date_received<'2026-11-01')/SUM(date_received>='2024-11-01' AND date_received<'2025-11-01')-1),2) growth,
 SUM(MONTH(date_received)<>1 AND date_received>='2024-11-01' AND date_received<'2025-11-01') prev_nj,
 SUM(MONTH(date_received)<>1 AND date_received>='2025-11-01' AND date_received<'2026-11-01') lat_nj,
 ROUND(100*(SUM(MONTH(date_received)<>1 AND date_received>='2025-11-01' AND date_received<'2026-11-01')/SUM(MONTH(date_received)<>1 AND date_received>='2024-11-01' AND date_received<'2025-11-01')-1),2) growth_nj
FROM analysis_work.wallet_complaints_analysis WHERE company NOT IN ('PAYPAL HOLDINGS, INC','BLOCK, INC.') GROUP BY issue ORDER BY latest DESC;
-- [Q4_nojan_total_share]
SELECT issue, SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND MONTH(date_received)<>1) n,
 ROUND(100*SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND MONTH(date_received)<>1)/(SELECT SUM(date_received>='2025-11-01' AND date_received<'2026-11-01' AND MONTH(date_received)<>1) FROM analysis_work.wallet_complaints_analysis),2) sh
FROM analysis_work.wallet_complaints_analysis GROUP BY 1 ORDER BY 2 DESC;
-- [Q4_monthly]
SELECT DATE_FORMAT(date_received,'%Y-%m') m, COUNT(*) n FROM analysis_work.wallet_complaints_analysis GROUP BY 1 ORDER BY 1;
-- [Q4_jan25_by_company_issue]
SELECT company, issue, COUNT(*) n FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-01-01' AND date_received<'2025-02-01' GROUP BY 1,2 ORDER BY 3 DESC LIMIT 5;
-- [Q4_unauth_growth_by_company]
SELECT company, SUM(date_received>='2024-11-01' AND date_received<'2025-11-01') prev, SUM(date_received>='2025-11-01' AND date_received<'2026-11-01') lat FROM analysis_work.wallet_complaints_analysis WHERE issue LIKE 'Unauthorized%' GROUP BY 1 ORDER BY 3 DESC LIMIT 5;
-- [M4_thru_sep]
SELECT issue, SUM(company_response='Closed with monetary relief') mb, SUM(company_response LIKE 'Closed%') cl, ROUND(100*SUM(company_response='Closed with monetary relief')/SUM(company_response LIKE 'Closed%'),2) r, SUM(company_response NOT LIKE 'Closed%') excl
FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-11-01' AND date_received<'2026-10-01' GROUP BY issue WITH ROLLUP;
-- [InProg_by_month]
SELECT DATE_FORMAT(date_received,'%Y-%m') m, SUM(company_response NOT LIKE 'Closed%') open_n, COUNT(*) n FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2026-05-01' GROUP BY 1;
-- [Unauth_share_pp_block]
SELECT SUM(company IN ('PAYPAL HOLDINGS, INC','BLOCK, INC.')) pb, COUNT(*) n FROM analysis_work.wallet_complaints_analysis WHERE issue LIKE 'Unauthorized%' AND date_received>='2025-11-01' AND date_received<'2026-11-01';
-- [Unauth_growth_total]
SELECT SUM(company IN ('PAYPAL HOLDINGS, INC','BLOCK, INC.') AND date_received>='2025-11-01') pbl, SUM(company IN ('PAYPAL HOLDINGS, INC','BLOCK, INC.') AND date_received<'2025-11-01' AND date_received>='2024-11-01') pbp FROM analysis_work.wallet_complaints_analysis WHERE issue LIKE 'Unauthorized%';
-- [Jan25_company]
SELECT company, COUNT(*) n FROM analysis_work.wallet_complaints_analysis WHERE date_received>='2025-01-01' AND date_received<'2025-02-01' GROUP BY 1 ORDER BY 2 DESC LIMIT 4;
-- [Monthly_by_co]
SELECT DATE_FORMAT(date_received,'%Y-%m') m, SUM(company LIKE 'PAYPAL%') pp, SUM(company LIKE 'BLOCK%') bl, SUM(company LIKE 'EARLY%') ews, COUNT(*) n FROM analysis_work.wallet_complaints_analysis WHERE date_received BETWEEN '2024-09-01' AND '2025-04-30' GROUP BY 1;
-- [Raw_cross]
SELECT SUM(LEFT(date_received,10)>='2025-11-01' AND LEFT(date_received,10)<'2026-11-01') lat, SUM(LEFT(date_received,10)>='2024-11-01' AND LEFT(date_received,10)<'2025-11-01') prev, COUNT(DISTINCT complaint_id) d, COUNT(*) n FROM analysis_work.wallet_complaints_raw WHERE LEFT(date_received,10)<'2026-11-01';
-- [Nulls]
SELECT SUM(issue IS NULL) ni, SUM(company IS NULL) nc, SUM(company_response IS NULL) nr, COUNT(DISTINCT company) cos, COUNT(DISTINCT issue) iss FROM analysis_work.wallet_complaints_analysis;
