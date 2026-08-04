-- Approval Analysis Queries
-- Financial Risk & Loan Approval Analytics Dashboard


-- 1. Loan Approval Distribution

SELECT
    CASE
        WHEN loan_approved = TRUE THEN 'Approved'
        ELSE 'Rejected'
    END AS approval_status,
    COUNT(*) AS applications
FROM loan_applications
GROUP BY approval_status;


-- 2. Approval Rate by Employment Status

SELECT
    employment_status,
    COUNT(*) AS total_applications,
    SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END) AS approved_applications,
    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal 
        / COUNT(*)) * 100,
        1
    ) AS approval_rate
FROM loan_applications
GROUP BY employment_status
ORDER BY approval_rate DESC;


-- 3. Approval Rate by Credit Score Band

SELECT
    CASE
        WHEN credit_score < 580 THEN 'Poor (<580)'
        WHEN credit_score BETWEEN 580 AND 669 THEN 'Fair (580-669)'
        WHEN credit_score BETWEEN 670 AND 739 THEN 'Good (670-739)'
        WHEN credit_score BETWEEN 740 AND 799 THEN 'Very Good (740-799)'
        ELSE 'Excellent (800+)'
    END AS credit_score_band,

    COUNT(*) AS total_applications,

    SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END) AS approved_applications,

    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal 
        / COUNT(*)) * 100,
        1
    ) AS approval_rate

FROM loan_applications

GROUP BY credit_score_band
ORDER BY approval_rate DESC;


-- 4. Approval Rate by Debt Burden

SELECT
    CASE
        WHEN debt_to_income_ratio < 20 THEN 'Low Debt Burden (<20%)'
        WHEN debt_to_income_ratio BETWEEN 20 AND 40 THEN 'Moderate Debt Burden (20-40%)'
        WHEN debt_to_income_ratio BETWEEN 40 AND 60 THEN 'High Debt Burden (40-60%)'
        ELSE 'Very High Debt Burden (>60%)'
    END AS debt_category,

    COUNT(*) AS total_applications,

    SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END) AS approved_applications,

    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal 
        / COUNT(*)) * 100,
        1
    ) AS approval_rate

FROM loan_applications

GROUP BY debt_category
ORDER BY approval_rate DESC;