# Dataset: CFPB Consumer Complaint Database

## Phase 6: Showing the results

## Goal

To turn my checked findings into charts and a one-page brief, because seeing the findings as charts first shows what the dashboard needs to show.

## Data used

- **Findings:** `docs/analysis.md` (checked in Phase 5)

- **Chart data:** 5 CSV files in `results/`

- **Colour palette:** Charcoal #565264, Dim Grey #706677, Dusty Mauve #A6808C, Almond Silk #CCB7AE, Dust Grey #D6CFCB

---

## What I did

1. I made 5 charts, one for each question plus the January spike, and each chart has its key numbers and a one-line takeaway.

2. I wrote a one-page brief for a support team manager with the answer, 4 findings, 3 recommendations and the caveats.

3. I chose my own colour palette and made a Power BI theme file (`powerbi/wallet-theme.json`) so the dashboard will match.

---

## What I found

* Chart 4 is the most important chart, because it shows the pick changes when PayPal and Block are removed, so the answer is tentative.

* What I would tell a manager: PayPal and Block have the biggest share of the data, so their problem shows up as the biggest problem. Fix Unauthorized transactions there first, but without them Trouble accessing funds is the one problem that is growing, so watch it too.

---

## Decisions and why

* I kept the recommendation to ask PayPal and Block what changed, because they hold most of the extra complaints and the data can't say why, so asking them is the way to find out.

* I fixed the brief to say about 500 complaints a month before the spike and 1,000+ after, because "about 1,000 a month" made the spike look smaller and didn't match chart 5.

---

## Limits

* The charts are a preview to plan the dashboard, not the final dashboard.

* The brief's recommendations are suggestions, because the data shows where complaints went up, not whether these actions would bring them down.

