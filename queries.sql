-- name: kpis
SELECT COUNT(*) AS "Customers", ROUND(100.0*AVG(Churn='Yes'),1) AS "Churn rate %",
  ROUND(SUM(CASE WHEN Churn='Yes' THEN MonthlyCharges END)) AS "Monthly revenue lost ($)" FROM t;

-- name: contract
SELECT Contract AS label, ROUND(100.0*AVG(Churn='Yes'),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: tenure
SELECT CASE WHEN tenure<=12 THEN '0-12 months' WHEN tenure<=24 THEN '13-24 months' WHEN tenure<=48 THEN '25-48 months' ELSE '49+ months' END AS label, ROUND(100.0*AVG(Churn='Yes'),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: internet
SELECT InternetService AS label, ROUND(100.0*AVG(Churn='Yes'),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: payment
SELECT PaymentMethod AS label, ROUND(100.0*AVG(Churn='Yes'),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: status
SELECT CASE Churn WHEN 'Yes' THEN 'Churned' ELSE 'Retained' END AS label, COUNT(*) AS value FROM t GROUP BY 1;

-- name: mix
SELECT Contract AS label, SUM(Churn='No') AS Retained, SUM(Churn='Yes') AS Churned FROM t GROUP BY 1;

-- name: lost
SELECT PaymentMethod AS label, COUNT(*) AS value FROM t WHERE Churn='Yes' GROUP BY 1 ORDER BY 2 DESC;

