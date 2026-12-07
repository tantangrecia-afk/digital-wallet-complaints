# Dataset: CFPB Consumer Complaint Database

## Phase 2: Checking the data

- **Part used:** Mobile or digital wallet complaints
- **Downloaded:** December 7, 2026
- **Size:** 42,955 complaints and 15 columns

## What I did

1. Downloaded the CSV file.
2. Counted the rows in the CSV: 42,955.
3. Created an empty table in MySQL.
4. Loaded all 42,955 complaints into the table.

## Creating and loading the complaints table in MySQL

![Creating the complaints table in MySQL](../images/02-create-table.png)

![Loading 42,955 complaints into MySQL](../images/02-load-table.png)

![Viewing the loaded complaints in MySQL](../images/02-load-data.png)

## What I found

- There are no repeated complaint IDs.
- Blank values are written as "None".

## Decisions and why

- I loaded every column as text so that the data would go in as it was. I will convert the data types in Phase 3.

## Limits

- Late November 2026 may be incomplete because complaints can take up to 15 days to be published.
