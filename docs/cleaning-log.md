# Dataset: CFPB Consumer Complaint Database

## Phase 3: Cleaning the data

## Data used

- **Original table:** `wallet_complaints_raw` (not changed)

- **Size:** 42,955 complaints and 15 columns

## What I did

1. I Identified that there is None values in the column state.

![Find the None states](../images/03-find-none.png)

![Counting the None states](../images/03-none-before.png)

2. I made the None values into a empty cell or to a NULL using NULLIF and used NY as a comparison that is didn't affect any values.

![None becomes NULL and NY stays the same](../images/03-none-after.png)

3. In other Columns with state that includes zip_code, tags and company_public_response has "None" values as well, I turned them to NULL cells using NULLIF.

![None becomes NULL in all included columns](../images/03-none-all-columns.png)

4. I turned the text dates into real dates using LEFT to separate 10 characters then used CAST to turn it into a date value to be able to read as a proper date.

![Text dates become real dates](../images/03-date-after.png)

5. I added both date columns to my cleaning query.

![Both date columns are fixed](../images/03-date-all-columns.png)

6. I counted the complaints received on or after December 1, 2026.

![Counting the December 2026 complaints](../images/03-december-before.png)

7. I left them out of my cleaning query using LEFT and then CAST to separate the date and WHERE to leave out all complaints from December 2026 because it is still an incomplete data.

![December 2026 is left out of my cleaning query](../images/03-december-after.png)

8. I needed to check columns product, sub_product, and sub_issue by using DISTINCT.

![The three columns have only one value each](../images/03-same-columns.png)

9. Then I left column product, sub_product, and sub_issue out of the table.

![The cleaning query without the three columns](../images/03-clean-columns.png)

10. I looked for companies with more than one spelling by grouping the names and ignoring the capital letters using UPPER.

![One company has two spellings](../images/03-company-before.png)

11. To put in the final cleaned table and negate the different spelling I used UPPER.

![All company names are in capitals](../images/03-company-after.png)

12. I changed the date in my query to leave out November 2026 and created the new table `wallet_complaints_clean`. 

![query Clean table](../images/03-query-clean-table.png)

13. I counted the complaints from November 1 to 30, 2026 in the raw table (1,767) to check how many were left out.

14. Lastly, I made a view called `wallet_complaints_analysis` with only the 5 columns that answers the questions we have, which are complaint_id, issue, date_received, company_response and company.

![The analysis view has all 41,169 complaints](../images/03-analysis-view.png)

## What I found

* 1035 complaints have "None" as the state.
* In my test, I turned "None"  to NULL values in other columns that includes zip_code, tags and company_public_response.
* date_received and date_sent_to_company were stored as text that includes the time as well.
* 19 complaints were from December 2026, which leaves 42,936 complaints.
* product, sub_product, and sub_issue columns has only 1 distinct value.
* One out of 331 companies was written in two ways in all capital and in a normal way.
* Double checked if Chime Financial Inc and Chime Inc. are the same but based on research, they aren't.
* 1,767 complaints were from November 2026, which leaves 41,169 complaints.

## Decisions and why

* I changed "None" to NULL cause SQL would treat "None" as real value in these columns instead of a missing value.
* I converted the dates to real dates as we will use dates to see the volume of complaints per date.
* I left out December 2026 because December 2026 is still incomplete.
* I left out product, sub_product, and sub_issue columns because they are just noise, as every complaint has the same value.
* I changed the company names to capitals to prevent 2 categories of the same company.
* I kept the two Chime companies separate because after further investigation it is not the same company.
* I left out November 2026 because not all of its complaints had been published yet, so including it would make our growth numbers look too low.
* I kept the 12 columns in the cleaned table because we might need the other columns for different arguments, but this time I think that my analysis will only be needing 5 columns as they align on how we will answer our questions.