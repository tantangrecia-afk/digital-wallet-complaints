# Digital Wallet Complaints Analysis

**Which digital wallet complaint problem should a support team fix first?**

A portfolio project that uses 41,169 public CFPB complaints, MySQL and Power BI to help a fictional e-wallet support manager decide what to fix first.

**Status:** Complete · **Read the story:** [PORTFOLIO.md](PORTFOLIO.md) · **One-page brief:** [brief.md](brief.md)

![Dashboard, page 1: The answer](images/07-dashboard-page1.jpg)

## The answer (tentative)

Fix **Unauthorized transactions** first, mainly at PayPal and Block. It is the biggest problem (7,242 complaints, 35.2%) and grew +42.6%. The answer is tentative because PayPal and Block account for 99% of its growth; without them, **Trouble accessing funds** becomes the pick.

## Questions

1. What do people complain about most?
2. Which problems are growing?
3. How often do complaints end with money back?
4. What should the team fix first?

## Data

[CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/): mobile or digital wallet complaints, December 2023 to October 2026 (downloaded December 7, 2026). The raw data is not stored in this repository.

## Tools

- **MySQL 8.0:** loading, cleaning and analysis
- **Power BI Desktop:** Power Query, DAX measures, two-page dashboard

## Documentation

- [Phase 1: Framing the problem](docs/problem.md)
- [Phase 2: Checking the data](docs/data.md)
- [Phase 3: Cleaning the data](docs/cleaning-log.md)
- [Phase 4: Finding the answer](docs/analysis.md)
- [Phase 5: Checking the numbers](docs/numbers-check.md)
- [Phase 6: Showing the results](docs/results.md): [chart preview](results/charts.html) and [one-page brief](brief.md)
- [Phase 7: Building the dashboard](docs/dashboard.md): Power BI project in [powerbi/](powerbi/)
- [Phase 8: Portfolio summary](PORTFOLIO.md)
- [Metric definitions](metrics.md)
- [SQL scripts](sql/)

## Repository layout

| Folder | What is inside |
|---|---|
| `docs/` | One page per phase: goal, data, steps, findings, decisions, limits |
| `sql/` | Every query, named by phase (`03_...` cleaning, `04_...` analysis) |
| `results/` | Chart data (CSV) and the HTML chart preview |
| `powerbi/` | Power BI project (`wallet-complaints.pbip`) and color theme |
| `images/` | Query screenshots, charts and dashboard pictures |

## How to open the dashboard

1. Download the CFPB data (product: Mobile or digital wallet) and build the tables with the scripts in `sql/` (02 → 03).
2. Export the view `wallet_complaints_analysis` to `data/wallet_complaints_analysis.csv`.
3. Open `powerbi/wallet-complaints.pbip` in Power BI Desktop. If the CSV is in another folder, update the file path in Transform data → Data source settings.
