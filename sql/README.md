# SQL scripts

Run in this order in MySQL 8.0. The scripts use a schema called `analysis_work`.

| # | File | Writes | What it does |
|---|---|---|---|
| 10 | `sql/02_create_raw_table.sql` | `analysis_work.wallet_complaints_raw` | Creates the empty table |
| 20 | `sql/02_load_raw_data.sql` | `analysis_work.wallet_complaints_raw` | Loads the CSV; run once only |
