CREATE TABLE analysis_work.wallet_complaints_raw (
    date_received           VARCHAR(255),
    product                 VARCHAR(255),
    sub_product             VARCHAR(255),
    issue                   VARCHAR(255),
    sub_issue               VARCHAR(255),
    company_public_response VARCHAR(255),
    company                 VARCHAR(255),
    state                   VARCHAR(255),
    zip_code                VARCHAR(255),
    tags                    VARCHAR(255),
    submitted_via           VARCHAR(255),
    date_sent_to_company    VARCHAR(255),
    company_response        VARCHAR(255),
    timely_response         VARCHAR(255),
    complaint_id            VARCHAR(255)
);