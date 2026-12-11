# Phase 7: Building the dashboard

---

## Goal

Build a two-page Power BI dashboard that shows a support manager, at a glance, which complaint problem to fix first and how sure we are.

---

## Data used

- `data/wallet_complaints_analysis.csv`: the analysis view exported from MySQL (41,169 complaints, 5 columns, Dec 2023 to Oct 2026, no blanks).
- `powerbi/wallet-theme.json`: the mauve color theme.
- Report file: `powerbi/wallet-complaints.pbip`.

---

## What I did

1. Loaded the CSV with Get data → Text/CSV and set the column types (date_received as Date).
2. Applied the mauve theme.
3. Made a Calendar table (1,066 days), marked it as the date table, and connected it to Complaints (one-to-many).
4. Added two columns: Company group (PayPal & Block / Other companies) and Problem (short names).
5. Made a Check table with 3 rows (All months, Without January, Without PayPal & Block) for chart 4's buttons.
6. Wrote the measures in a `_Measures` table, sorted into folders: 1 Counts, 2 Growth, 3 Share, 4 Money back, 5 Chart 4 check, 6 Page helpers.
7. Checked every measure on a hidden "Check numbers" page against my Phase 4 SQL results.
8. Built two pages: The answer and The details.
9. Took screenshots: `images/07-dashboard-page1.jpg` and `images/07-dashboard-page2.jpg`.

![Page 1: The answer](../images/07-dashboard-page1.jpg)

![Page 2: The details](../images/07-dashboard-page2.jpg)

---

## What I found

- Every measure matched my Phase 4 numbers: 20,598 latest-year complaints, Unauthorized 7,242 (35.2%, +42.6%), money-back rate 8.9% overall and 15.0% for Unauthorized.
- The decision rule works inside Power BI. Chart 4 picks Unauthorized for All months and Without January, and Trouble accessing funds Without PayPal & Block.
- From page 1 alone, a manager learns that Unauthorized transactions is the biggest and a fast-growing problem, and that the pick depends on PayPal and Block.

---

## Decisions and why

- **Two pages, not one:** five charts on one page would be crowded and hard to read at a glance. Page 1 gives the answer; page 2 holds the details for anyone who wants to dig in.
- **Buttons for the 3 checks on chart 4:** one chart with buttons saves space, and clicking between checks shows the pick changing, which explains "tentative" better than words.
- **Chart 2 shows only the 4 biggest problems:** the small problems have so few complaints that their growth swings wildly (up to +304%), which squashed the bars of the problems that matter. The 4 big ones are 94% of complaints.
- **A separate Check table with no relationship:** it only holds the button names. The measures read which button is clicked and switch their formula; a relationship would filter the complaints by mistake.
- **Measures in numbered folders:** with about 25 measures, folders by formula type make each one easy to find, and the numbers keep them in build order.

---

## Limits

- The data is a snapshot up to October 31, 2026. New complaints will not show until the data is reloaded and the report refreshed.
- The close-call rule (≥95% of the top count) is not in the formula, because it never happens here: the runner-up is at most 73% of the pick.
- Chart 2 leaves out the 5 small problems, so it cannot show that January 2025 made Disclosures and Advertising only look like they shrank. That finding is in the analysis page and the brief.
- I could not publish to Power BI Service, so the dashboard is shared as the Power BI project file and screenshots in this repo.
