-- Key Performance Indicators

-- Total Loan Applications

SELECT 
    COUNT(*) AS total_applications
FROM loan_applications;


-- Approved Applications

SELECT
    COUNT(*) AS approved_applications
FROM loan_applications
WHERE loan_approved = TRUE;


-- Approval Rate

SELECT
    ROUND(
        (COUNT(*) FILTER (WHERE loan_approved = TRUE)::decimal 
        / COUNT(*)) * 100,
        2
    ) AS approval_rate
FROM loan_applications;


-- Average Loan Amount

SELECT
    ROUND(AVG(loan_amount),2) AS average_loan_amount
FROM loan_applications;


-- Average Credit Score

SELECT
    ROUND(AVG(credit_score),0) AS average_credit_score
FROM loan_applications;


-- Average Risk Score

SELECT
    ROUND(AVG(risk_score),0) AS average_risk_score
FROM loan_applications;