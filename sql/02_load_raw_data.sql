-- Load the raw CFPB complaints into the table made by 02_create_raw_table.sql.
-- Run once only: running it again would add every complaint twice.
-- The CSV must first be copied to the MySQL Uploads folder.

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/wallet_complaints_raw.csv'
INTO TABLE analysis_work.wallet_complaints_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
