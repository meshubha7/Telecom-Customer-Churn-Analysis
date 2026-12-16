USE telecom_churn_analysis;

-- customers who churn have higher average monthly charges than retained customers

SELECT
    Churn,
    COUNT(*) AS total_customers,
    AVG(MonthlyCharges) AS avg_monthly_charges
FROM telecom_churn
GROUP BY Churn
ORDER BY avg_monthly_charges DESC;

-- Two Year contract type generates the highest average monthly charges

SELECT
    Contract,
    COUNT(*) AS total_customers,
    AVG(MonthlyCharges) AS avg_monthly_charges
FROM telecom_churn
GROUP BY Contract
ORDER BY avg_monthly_charges DESC;

-- Identify customer segments with high churn rates and high average monthly charges.

SELECT
    Contract,total_customers,churned_customers,
   ROUND( (churned_customers / total_customers) * 100.0,2) AS churn_rate,
   avg_monthly_charges
FROM
(
    SELECT
       contract, COUNT(*) AS total_customers,
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS churned_customers,
	AVG(MonthlyCharges) AS avg_monthly_charges
    FROM telecom_churn
    GROUP BY Contract
    )
AS churn_summary
ORDER BY churn_rate DESC;