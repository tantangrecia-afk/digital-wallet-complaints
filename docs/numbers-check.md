# Dataset: CFPB Consumer Complaint Database

## Phase 5: Checking the numbers

## Goal

To check that every number in my Phase 4 page is correct before I show it to anyone, because once people see a wrong number, they stop trusting the rest.

## Data used

- **Page checked:** `docs/analysis.md`

- **Checker's queries:** `sql/04b_check.sql`

- **Same view and years as Phase 4:** `wallet_complaints_analysis`, November 2024 to October 2026

---

## What I did

1. An independent checker recalculated all 61 numbers in my page with different SQL (`SUM` and different date ranges instead of `COUNT(DISTINCT CASE ...)` and `BETWEEN`), so a match outcome really means something.

2. It went through a list of common mistakes: uneven date windows, double counting, wrong filters, adding up rounded numbers, and claims of cause.

3. It checked my wording against the numbers.

## What I found

* Verdict: **Share with caveats**. All 61 numbers matched.

* No SQL was wrong. 5 sentences needed fixing:

  1. Q2 said Disclosures and Advertising "shrank", but without January they grew, so the page contradicted itself.

  2. The Answer line didn't say "tentative".

  3. "PayPal and Block drove the growth" claimed a cause. Now it says they account for 2,151 of the 2,163 extra Unauthorized complaints (99%).

  4. The "likely because" reasons can't be tested with this data, so they now say "one possible reason (not tested)".

  5. The money-back rate didn't mention the 254 complaints that were left out. Using complaints through September 30, 2026, the rate is 8.7%, so the story stays the same.

---

## Decisions and why

* I fixed the 5 must-fix items and left 9 nice-to-have items for later, because they changed what the page claims, while the nice-to-haves only add detail.

---

## Limits

* The checker checked the numbers in the text, not the screenshots.

* The checker can't explain why January 2025 had a spike, because the data set doesn't tell us why.

