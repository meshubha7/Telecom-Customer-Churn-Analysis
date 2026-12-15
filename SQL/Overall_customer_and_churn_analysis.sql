CREATE DATABASE telecom_churn_analysis;
USE telecom_churn_analysis;

-- total number of customers
SELECT COUNT(*) AS total_records
FROM telecom_churn;

DESCRIBE telecom_churn;

-- verifying the table records
SELECT *
FROM telecom_churn
LIMIT 10;

-- distinct customerID 
SELECT COUNT(DISTINCT customerID) AS unique_customers
FROM telecom_churn;

-- churn distribution shows that 498 stayed while 492 churned
SELECT Churn,COUNT(*) AS customer_count
FROM telecom_churn
GROUP BY Churn;

-- The overall customers churn rate : 50.30%
SELECT churned_customers,(churned_customers/total_customers)*100.0 AS churn_rate from 
  (SELECT
    COUNT(*) AS total_customers,
    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
      ) AS churned_customers
   FROM telecom_churn
   )
   AS churn_summary;


