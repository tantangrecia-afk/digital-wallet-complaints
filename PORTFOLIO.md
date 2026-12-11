# Which digital wallet problem should a support team fix first?

**A data analysis project with SQL and Power BI, using 41,169 public CFPB complaints about mobile and digital wallets.**

![Dashboard, page 1: The answer](images/07-dashboard-page1.jpg)

---

## The question

A support manager at an e-wallet company has limited time. Which customer problem should the team fix first?

I turned that into four questions:

1. What do people complain about most?
2. Which problems are growing?
3. How often do complaints end with money back?
4. What should the team fix first?

To answer question 4 the same way every time, I wrote a **decision rule** before looking at the results: keep problems with at least 10% of complaints, keep those that grew at least 10%, then pick the one with the most complaints. Two confidence checks follow: rerun without January (an unusual spike) and without the two biggest companies. Same pick every time = firm; otherwise = tentative.

---

## The data

- **Source:** [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/), product "Mobile or digital wallet", downloaded December 7, 2026.
- **Size:** 42,955 complaints and 15 columns raw; 41,169 complaints after cleaning.
- **Period compared:** November 2025 to October 2026 (latest year) against November 2024 to October 2025.

---

## Tools

- **MySQL 8.0:** loading, cleaning and all analysis queries (`CASE WHEN`, window functions, views)
- **Power BI Desktop:** Power Query, a date table, relationships, DAX measures, a two-page dashboard
- **Git and GitHub:** one documented page per phase

---

## What I did

1. **Framed the problem:** wrote the questions, metric definitions and the decision rule ([problem.md](docs/problem.md), [metrics.md](metrics.md)).
2. **Checked the data:** loaded the CSV into MySQL as text and confirmed all 42,955 rows arrived ([data.md](docs/data.md)).
3. **Cleaned the data:** turned "None" into real blanks, text dates into real dates, dropped 3 columns that had one value each, merged company names that differed only by capital letters, and left out November and December 2026 because they were not fully published ([cleaning-log.md](docs/cleaning-log.md)).
4. **Found the answer:** counted, compared years, worked out growth, share and money-back rate, and applied the decision rule with both confidence checks ([analysis.md](docs/analysis.md)).
5. **Checked the numbers:** recomputed all 61 headline numbers independently; all matched, and the wording was tightened where it claimed more than the data shows ([numbers-check.md](docs/numbers-check.md)).
6. **Showed the results:** five charts and a one-page brief for a manager ([results.md](docs/results.md), [brief.md](brief.md)).
7. **Built the dashboard:** a two-page Power BI report whose numbers were checked against the SQL results ([dashboard.md](docs/dashboard.md)).

---

## What I found

1. **Four problems make up 94.3% of complaints.** Unauthorized transactions is the biggest: 7,242 complaints (35.2%).
2. **All four are growing by more than 10%.** Unauthorized transactions grew +42.6%, and +76.4% without the January 2025 spike.
3. **Money back is rare overall.** 8.9% of closed complaints ended with money back; 15.0% for Unauthorized transactions, but only 3.7% for Trouble accessing funds.
4. **Two companies drive the answer.** PayPal and Block have 75.4% of complaints and 2,151 of the 2,163 extra Unauthorized complaints (99%). Without them, Unauthorized grew only +0.8%, and Trouble accessing funds becomes the pick.

**Answer (tentative):** fix Unauthorized transactions first, mainly at PayPal and Block, and watch Trouble accessing funds across the other wallets.

![Dashboard, page 2: The details](images/07-dashboard-page2.jpg)

---

## What I learned

- **Check one unusual month before trusting growth.** January 2025 had 3,455 complaints, mostly from two companies, which made two problems look like they shrank when they actually grew.
- **Check who is behind a trend.** The overall answer was really a PayPal and Block answer; rerunning without them changed the pick.
- **Every number in a query needs the same period.** A share column that quietly counted all dates gave wrong percentages until I fixed it.
- **Say "one possible reason (not tested)" instead of "because".** Complaint counts show what happened, not why.

---

## Limits

- These are complaints sent to the CFPB, not all wallet users.
- "Money back" is reported by the company, and 254 open cases may still change.
- The data stops at October 31, 2026; the cause of the January 2025 spike is unknown.

---

## What I would do next

- Ask PayPal and Block what changed in January 2025.
- Track Trouble accessing funds monthly for the other wallets.
- Add the complaint text (narratives) to see what "Unauthorized" complaints are about.

---

## Resume bullets

- Analyzed 41,169 CFPB digital-wallet complaints in MySQL to decide which problem a support team should fix first, using a decision rule set before the analysis (≥10% share, ≥10% growth).
- Found that one problem made up 35.2% of complaints and grew 42.6%, and showed with two confidence checks that 99% of its growth came from two companies, so the recommendation was marked tentative.
- Built a two-page Power BI dashboard (Power Query, date table, 26 DAX measures) where buttons rerun the decision rule live; every number was checked against the SQL results.
