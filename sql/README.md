# SQL scripts

Run in this order in MySQL 8.0. The scripts use a schema called `analysis_work`.

| # | File | Writes | What it does |
|---|---|---|---|
| 10 | `sql/02_create_raw_table.sql` | `analysis_work.wallet_complaints_raw` | Creates the empty table |
| 20 | `sql/02_load_raw_data.sql` | `analysis_work.wallet_complaints_raw` | Loads the CSV; run once only |
| 30 | `sql/03_check_none.sql` | nothing | Counts the complaints with "None" as the state |
| 40 | `sql/03_check_company.sql` | nothing | Finds companies written with different capital letters |
| 50 | `sql/03_clean_data.sql` | `analysis_work.wallet_complaints_clean` | Builds the clean table (41,169 complaints); drop the old table first when rerunning |
| 60 | `sql/03_analysis_view.sql` | `analysis_work.wallet_complaints_analysis` (view) | Shows only the 5 columns the analysis uses |
| 70 | `sql/04_q1_top_problems.sql` | nothing | Q1: complaints for each problem, latest year |
| 80 | `sql/04_q1_share.sql` | nothing | Q1: each problem's share of the latest year |
| 90 | `sql/04_q2_yearly_counts.sql` | nothing | Q2: complaints for each problem, year before vs latest year |
| 100 | `sql/04_q2_growth.sql` | nothing | Q2: growth % for each problem |
| 110 | `sql/04_q2_growth_no_january.sql` | nothing | Q2 check: growth % without January |
| 120 | `sql/04_q3_responses.sql` | nothing | Q3: complaints for each company response |
| 130 | `sql/04_q3_money_back_rate.sql` | nothing | Q3: money-back rate for each problem |
| 140 | `sql/04_q4_top_companies.sql` | nothing | Q4: top 5 companies by complaints |
| 150 | `sql/04_q4_growth_no_top2.sql` | nothing | Q4 check: share and growth without PayPal and Block |
