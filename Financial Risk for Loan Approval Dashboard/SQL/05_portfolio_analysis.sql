-- Portfolio Analysis Queries
-- Financial Risk & Loan Approval Analytics Dashboard


-- 1. Loan Purpose Analysis

SELECT
    loan_purpose,

    COUNT(*) AS total_applications,

    SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)
    AS approved_applications,

    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal
        / COUNT(*)) * 100,
        1
    ) AS approval_rate,

    ROUND(AVG(loan_amount),2) AS average_loan_amount

FROM loan_applications

GROUP BY loan_purpose
ORDER BY total_applications DESC;



-- 2. Monthly Application Trend

SELECT
    DATE_TRUNC('month', application_date) AS application_month,

    COUNT(*) AS total_applications,

    SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)
    AS approved_applications,

    ROUND(
        (SUM(CASE WHEN loan_approved = TRUE THEN 1 ELSE 0 END)::decimal
        / COUNT(*)) * 100,
        1
    ) AS approval_rate

FROM loan_applications

GROUP BY application_month

ORDER BY application_month;