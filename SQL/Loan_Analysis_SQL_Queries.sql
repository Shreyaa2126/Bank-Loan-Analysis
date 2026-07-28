USE BankLoanAnalysis;

SELECT COUNT(*) AS TotalRows
FROM loan_data;

SELECT TOP 10 *
FROM loan_data;


SELECT
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN loan_approval_status = 0 THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data;


SELECT
    gender,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY gender
ORDER BY Approval_Rate DESC;


SELECT
    age_group,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY age_group
ORDER BY Approval_Rate DESC;


SELECT
    income_group,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY income_group
ORDER BY Approval_Rate DESC;


SELECT
    credit_group,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY credit_group
ORDER BY Approval_Rate DESC;


SELECT
    employment_status,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY employment_status
ORDER BY Approval_Rate DESC;


SELECT
    loan_purpose,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY loan_purpose
ORDER BY Approval_Rate DESC;


SELECT
    existing_loans,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY existing_loans
ORDER BY existing_loans;


SELECT
    transaction_group,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY transaction_group
ORDER BY Approval_Rate DESC;


SELECT
    residential_status,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) AS Approved,
    ROUND(SUM(CASE WHEN loan_approval_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY residential_status
ORDER BY Approval_Rate DESC;


SELECT TOP 10
    applicant_id,
    annual_income
FROM loan_data
ORDER BY annual_income DESC;


SELECT
    ROUND(AVG(credit_score),2) AS Average_Credit_Score
FROM loan_data;


SELECT
    employment_status,
    COUNT(*) AS Total_Applicants
FROM loan_data
GROUP BY employment_status
HAVING COUNT(*) > 5000;