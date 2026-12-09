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
