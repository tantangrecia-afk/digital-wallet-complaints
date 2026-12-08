# Metrics: Digital wallet complaints

**Status:** Approved · **Version:** v2 · **Approved:** 2026-12-08
**Based on:** none (file source: CFPB Consumer Complaint Database)

This file defines each number in the project. All worked examples use **made-up numbers**. Check values will be added once the data is saved.

**Base filter for every metric:** sub-product is "Mobile or digital wallet", and date received is from 2023-12-01 up to, but not including, 2026-11-01.

## Metrics

### M1 · Complaints
| Field | Value |
|---|---|
| Plain meaning | How many complaints were received |
| Formula | `COUNT(DISTINCT complaint_id)` |
| Filter | Base filter; all response types count |
| Date field · grain | Date received · month or Nov–Oct year |
| Comparisons | Complete months only, over periods of equal length |
| Required label | The period shown |
| Source | CFPB |
| Power BI measure | `Complaints` |
| Check value | Pending: total for the 35 months |
| Counter-metric | None: fewer complaints can also mean fewer users or less reporting |
| Worked example | See below |
| Second route | Excel PivotTable count |

**Example (made-up):**
| ID | Received | Response | Counted? |
|---|---|---|---|
| 1 | 2023-12-01 | Closed with explanation | Yes: first day of the period |
| 2 | 2026-02-10 | In progress | Yes: it is still a complaint |
| 2 | 2026-02-10 | In progress | No: repeated ID |
| 3 | 2026-12-02 | In progress | No: after the period ends |

Complaints = **2**.

### M2 · Share of complaints
| Field | Value |
|---|---|
| Plain meaning | Out of all complaints, the percentage about one problem |
| Formula | `complaints for the issue / complaints for all issues` |
| Filter | Base filter, latest year: 2025-11-01 to 2026-10-31 |
| Date field · grain | Date received · Nov–Oct year |
| Comparisons | Between problems in the same period |
| Required label | "Nov 2025–Oct 2026" |
| Source | CFPB |
| Power BI measure | `Complaint Share` |
| Check value | All shares add up to 100%; values pending |
| Counter-metric | M1: a share can fall while the count rises |
| Worked example | See below |
| Second route | Excel PivotTable, "% of column total" |

**Example (made-up):** problem B has 390 of 1,000 complaints. 390 / 1,000 = **39%**.

### M3 · Yearly growth
| Field | Value |
|---|---|
| Plain meaning | How much complaints rose or fell from the previous year |
| Formula | `(latest year - previous year) / previous year` |
| Filter | Base filter. Latest: Nov 2025–Oct 2026. Previous: Nov 2024–Oct 2025 |
| Date field · grain | Date received · Nov–Oct year |
| Comparisons | Full year against full year. With fewer than 30 complaints in the previous year, show counts only |
| Required label | "vs previous Nov–Oct year", plus the version without January |
| Source | CFPB |
| Power BI measure | `Complaints YoY %`, `Complaints YoY % (no January)` |
| Check value | Pending: both yearly totals |
| Counter-metric | M1: large growth can come from a small count |
| Worked example | See below |
| Second route | Excel: two yearly counts and one formula |

**January 2025 spike:** complaints rose sharply that month and the cause is unknown. The main figure keeps every month. A second figure removes January 2025 and January 2026, so both years have 11 months. Show both.

**Example (made-up):** problem B
| | Previous year | Latest year | Growth |
|---|---|---|---|
| All months (main figure) | 300 | 390 | 90 / 300 = **+30%** |
| January only | 100 | 40 | not used |
| Without January | 200 | 350 | 150 / 200 = **+75%** |

A high January in the previous year makes growth look smaller.

### M4 · Money-back rate
| Field | Value |
|---|---|
| Plain meaning | Out of all closed complaints, the percentage closed with money back |
| Formula | `"Closed with monetary relief" / all closed complaints` |
| Filter | Base filter, latest year. Closed = closed with explanation, non-monetary relief or monetary relief. Leaves out "In progress" and "Untimely response" |
| Date field · grain | Date received · Nov–Oct year |
| Comparisons | Between problems in the same period. Also check complaints received through 2026-09-30, because recent cases have had less time to close |
| Required label | "of closed complaints", plus the number left out |
| Source | CFPB |
| Power BI measure | `Money-Back Rate` |
| Check value | Pending: money-back and closed counts |
| Counter-metric | Number of complaints left out: if high, the rate may change later |
| Worked example | See below |
| Second route | Excel PivotTable of company response |

A low rate does not prove poor handling: the customer may not have been owed money. The data does not give amounts.

**Example (made-up):** problem B's 390 complaints
| Response | Complaints | In "closed"? |
|---|---|---|
| Closed with explanation | 290 | Yes |
| Closed with non-monetary relief | 40 | Yes |
| Closed with monetary relief | 30 | Yes, and counts as money back |
| In progress | 25 | No: no outcome yet |
| Untimely response | 5 | No: the outcome is not shown |

30 / 360 closed = **8.3%** (30 left out).

## Decision rule: what to fix first
1. **Big:** keep problems with at least 10% of latest-year complaints (M2).
2. **Growing:** of those, keep problems up at least 10% (M3, main figure).
3. **Pick** the one with the most latest-year complaints (M1).
4. **None growing:** pick the biggest problem and say that it is not growing.
5. **Close call:** if other problems left have at least 95% of the top count, pick the fastest-growing of them. If growth is equal to the whole percent, pick the one with more complaints.

**Confidence check:** repeat without January in both years, then without the two companies with the most complaints in the latest year. Same pick every time is **firm**; anything else is **tentative**. Money-back rate (M4) is background only.

**Example (made-up):**
| Problem | Previous year | Latest year | Share | Growth | Result |
|---|---|---|---|---|---|
| A | 500 | 520 | 52% | +4% | Big, but not growing |
| B | 300 | 390 | 39% | +30% | Big and growing: **fix first** |
| C | 100 | 90 | 9% | -10% | Too small |

## Terms
| Term | Means here | Not to be confused with |
|---|---|---|
| Problem | One of the 9 CFPB "Issue" values | The cause of a complaint |
| Money back | "Closed with monetary relief" | A full refund |
| Latest year | Nov 2025–Oct 2026 | Calendar year 2026 |

## Changes
| Version | Date | What changed | Why |
|---|---|---|---|
| v1 | 2026-12-07 | First version, approved | Not applicable |
| v2 | 2026-12-08 | Period now ends October 31, 2026; years run November to October | November 2026 was not fully published yet. Changed before any results were calculated |
