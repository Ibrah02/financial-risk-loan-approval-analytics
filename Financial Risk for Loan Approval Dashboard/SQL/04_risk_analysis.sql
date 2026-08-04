-- Risk Analysis Queries
-- Financial Risk & Loan Approval Analytics Dashboard


-- 1. Risk Profile Distribution

SELECT
    CASE
        WHEN risk_score >= 70 THEN 'High Risk'
        WHEN risk_score BETWEEN 40 AND 69 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category,

    COUNT(*) AS applicants

FROM loan_applications

GROUP BY risk_category
ORDER BY applicants DESC;



-- 2. High-Risk Applicant Profile

SELECT
    CASE
        WHEN risk_score >= 70 THEN 'High Risk'
        WHEN risk_score BETWEEN 40 AND 69 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category,

    COUNT(*) AS applicants,

    ROUND(AVG(credit_score),0) AS avg_credit_score,

    ROUND(AVG(annual_income),0) AS avg_income,

    ROUND(AVG(debt_to_income_ratio),1) AS avg_dti,

    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal
        / COUNT(*)) * 100,
        1
    ) AS approval_rate

FROM loan_applications

GROUP BY risk_category
ORDER BY applicants DESC;