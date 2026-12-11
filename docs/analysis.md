# Dataset: CFPB Consumer Complaint Database

## Phase 4: Finding the answer

## Goal

To answer the following questions that will help the support team:
1. What do people complain about most?
2. Which problems are growing?
3. How often do people get money back?
4. What should the team fix first?

## Data used

- **View:** `wallet_complaints_analysis` (5 columns)
- **Latest year:** November 2025 to October 2026
- **Year before:** November 2024 to October 2025
- **Metrics** (defined in `metrics.md`): [M1] complaint count, [M2] share, [M3] growth, [M4] money-back rate

---

## Question 1: What do people complain about most?

### What I did

1. I counted the complaints for each problem in the latest year using GROUP BY issue and distinct values of complaint_id.

![Complaints for each problem](../images/04-q1-counts.png)

2. I worked out each problem's share of all complaints using a percentage formula which in the query is dividing the count of the distinct value complaint_id to the sum of all distinct value of complaint_id, multiplying to 100 and rounding it to one decimal place.

![Share of complaints for each problem](../images/04-q1-share.png)

### What I found

* Most common problem is "Unauthorized transactions or other transaction problem" with 7242 complaints.
* The top four problems have 19,431 complaints together, while the other five have 378 or fewer each.
* There are 4 problems that are big, which are 10% or more, and these are "Unauthorized transactions or other transaction problem", "Fraud or scam", "Trouble accessing funds in your mobile or digital wallet", and "Managing, opening, or closing your mobile wallet account". Together they make up 94.3% of complaints (from unrounded counts).

---

## Question 2: Which problems are growing?

### What I did

1. I counted the complaints for each problem in both years, side by side, using a `CASE WHEN` to know the date of the previous year and the latest year and count them in order to be compared, so I didn't need a `WHERE`, because each `CASE WHEN` picks its own dates.

![Complaints for each problem in both years](../images/04-q2-yearly-counts.png)

2. I worked out how much each problem grew using the percent change formula, (latest − previous) ÷ previous × 100, repeating the whole COUNT because SQL builds all columns at the same time, so the names latest_year and previous_year don't exist yet.

![Growth of each problem](../images/04-q2-growth.png)

3. I reran the growth without January in both years using `WHERE MONTH(date_received) <> 1`, because January 2025 had a huge spike that made the year before look bigger, so growth looked smaller than it really was.

![Growth of each problem without January](../images/04-q2-growth-no-january.png)

### What I found

* All four big problems grew by more than 10%: Managing, opening, or closing account (+76.0%), Trouble accessing funds (+55.5%), Unauthorized transactions (+42.6%), and Fraud or scam (+16.6%).
* Overdraft, savings, or rewards features grew the most (+126.0%), but its numerical value is still quite small compared to the top movers we have.
* Confusing or missing disclosures (−47.7%) and Confusing or misleading advertising (−13.7%) fell with all months, but most of the drop comes from the January 2025 spike.
* The January 2025 spike is mostly two companies: Block (1,529 complaints that month) and Early Warning Services (1,019), against about 120 and 20 in a usual 2024 month. Block stayed higher afterwards (about 516 a month from February to October 2025), so part of the growth is a step up that started in January 2025.
* Without January, all four big problems still grew by more than 10%, and Unauthorized transactions grew even faster (+76.4%), so the answer that we had still holds.
* Without January, Confusing or missing disclosures (+10.2%) and Confusing or misleading advertising (+37.7%) grew instead of shrinking, so most of their drop comes from the January 2025 spike (Early Warning Services had 263 disclosure complaints that month).

---

## Question 3: How often do people get money back?

### What I did

1. I counted the complaints for each `company_response` in the latest year to see how companies answered.

![Complaints for each company response](../images/04-q3-responses.png)

2. I worked out the money-back rate for each problem using two `CASE WHEN` counts, monetary relief ÷ all Closed × 100, and `LIKE 'Closed with%'` to match every answer that starts with 'Closed with'.

![Money-back rate for each problem](../images/04-q3-money-back-rate.png)

### What I found

* Overall, 8.9% of closed complaints got money back (1,807 of 20,344). 254 complaints (223 in progress, 31 untimely) were left out. Using complaints through September 30, 2026, the rate is 8.7% overall and 14.7% for Unauthorized transactions, so the story stays the same.
* Unauthorized transactions got money back most often among the big four (15.0%). One possible reason (not tested) is that the money was taken without the owner's approval, so it can be traced and returned.
* Trouble accessing funds (3.7%) and Managing, opening, or closing account (1.8%) rarely got money back. One possible reason (not tested) is that these problems are mostly about getting into or unlocking the account, not money that was lost.
* Overdraft, savings, or rewards features had the highest rate (18.5%), but it has only 108 closed complaints, the fewest of all.

---

## Question 4: What should the team fix first?

### What I did

1. I applied the decision rule from `metrics.md` to my Question 1 and 2 results: keep problems with at least 10% share, keep those that grew at least 10%, then pick the one with the most complaints.

2. I counted the complaints for each company in the latest year and kept the top 5 using `LIMIT 5`, to find the two companies with the most complaints.

![Top 5 companies by complaints](../images/04-q4-top-companies.png)

3. I reran the growth and share without PayPal and Block using `WHERE company NOT IN (...)`, and added the share with `SUM(COUNT(...)) OVER ()` for the latest year only, then applied the decision rule again. Each check (without January, without the top two companies) was run on its own, not combined.

![Growth and share without the top two companies](../images/04-q4-growth-no-top2.png)

Note: in this table Overdraft, savings, or rewards features has only 27 complaints in the previous year (under 30), so its growth % is not reliable and I don't use it.

### What I found

* All four big problems passed both tests, so the pick is the one with the most complaints: Unauthorized transactions (7,242).
* It is not a close call, because Fraud or scam has only 73.3% of its count, which is under 95%.
* Without January, Unauthorized transactions is still the biggest (6,645) and all four still grew, so the pick stays the same without January.
* PayPal (7,965) and Block (7,566) together have 75.4% of the latest year's complaints, so their top problem may show up as the biggest problem for the entire dataset.
* Without PayPal and Block, Unauthorized transactions grew only +0.8%, so it fails the growing test. Only Trouble accessing funds passes (14.7% share, +14.9%), so the pick changes.
* The pick is tentative, because PayPal and Block account for 2,151 of the 2,163 extra Unauthorized complaints (99%).
* **Answer (tentative):** Fix Unauthorized transactions first, mainly at PayPal and Block. Without them, the pick changes to Trouble accessing funds, the problem that is growing across the other companies and should be watched.

---

## Decisions and why

* I counted each `complaint_id` only once to know how many complaints are there, so the same complaint is never counted twice.
* I used share instead of counts alone to know how big of a piece every problem occupies.
* For the money-back rate, I only used complaints that start with "Closed", because In progress and Untimely response complaints are not finished yet, so we don't know if they will get money back, and counting them would make the rate look lower.

---

## Limits

* These are complaints sent to the CFPB, not all wallet users, so we can't say how common a problem is among all users, only among people who complained.
* PayPal and Block have 75.4% of the complaints, so their problems shape the overall answer, and the other wallets can look different.
* "Closed with monetary relief" is reported by the company, so we can't be sure the money was really returned, or how much.
* January 2025 had an unusual spike (about 3,455 complaints, against about 500 to 630 in the two months before and about 1,000 to 1,350 in the months after), and the data doesn't say why.
* Money-back rates are a snapshot of the data downloaded on 2026-12-07. Open cases (254, mostly October 2026) may later close with or without money.
* November 2026 was left out because it was not fully published yet, so it only covers until October 2026.
* The reasons in my findings ("one possible reason (not tested)") are my best guesses, because complaint counts show what happened, not why it happened.
