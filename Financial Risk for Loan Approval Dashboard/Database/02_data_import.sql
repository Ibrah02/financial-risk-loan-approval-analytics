-- Financial Risk & Loan Approval Analytics Dashboard
-- CSV Data Import

COPY loan_applications
FROM '/path/to/financial_risk_loan_approval.csv'
DELIMITER ','
CSV HEADER;