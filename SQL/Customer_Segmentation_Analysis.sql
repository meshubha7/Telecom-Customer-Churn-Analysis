USE telecom_churn_analysis;

-- Identify which contract type has the highest customer churn rate.
SELECT
    Contract,total_customers,churned_customers,
   ROUND( (churned_customers / total_customers) * 100.0,2) AS churn_rate
FROM
(
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS churned_customers
    FROM telecom_churn
    GROUP BY Contract
    )
AS churn_summary
ORDER BY churn_rate DESC;

-- Identify which paymentmethod type has the highest customer churn rate.

SELECT
    PaymentMethod,total_customers,churned_customers,
   ROUND( (churned_customers / total_customers) * 100.0,2) AS churn_rate
FROM
(
    SELECT
        PaymentMethod,
        COUNT(*) AS total_customers,
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS churned_customers
    FROM telecom_churn
    GROUP BY PaymentMethod
    
) AS churn_summary
ORDER BY churn_rate DESC;

-- analyze distinct internet service types
select distinct(internetservice) from telecom_churn;

-- Identify which Internet Service type has the highest customer churn rate.

SELECT
    InternetService,total_customers,churned_customers,
   ROUND( (churned_customers / total_customers) * 100.0,2) AS churn_rate
FROM
(
    SELECT
        InternetService,
        COUNT(*) AS total_customers,
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS churned_customers
    FROM telecom_churn
    GROUP BY InternetService
) AS churn_summary
ORDER BY churn_rate DESC;

-- Analyse customer churn rates across different tenure groups (0–72 months)

SELECT
    tenure_group,total_customers,churned_customers,
   ROUND( (churned_customers / total_customers) * 100.0,2) AS churn_rate
   FROM
(
SELECT 
     CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS churned_customers
FROM telecom_churn
WHERE tenure BETWEEN 0 AND 72
GROUP BY tenure_group
) AS churn_summary
ORDER BY churn_rate DESC;

-- Key Findings: Customer Segmentation Analysis (Q4–Q7)

-- Contract Type: Two-year contract customers recorded the highest churn rate (51.79%), followed by month-to-month customers (50.94%) and one-year contract customers (48.78%).

-- Payment Method: Customers using electronic checks had the highest churn rate (52.41%), while bank transfer customers had the lowest (45.31%).

-- Internet Service: Fiber Optic customers showed the highest churn rate (54.18%), compared with DSL customers (48.83%) and customers without internet service (47.00%).

-- Customer Tenure: Churn rates were relatively consistent across tenure groups. Customers with 13–24 months of tenure had the highest churn rate (51.81%), while those with 25–48 months had the lowest (48.72%).