SELECT COUNT(*) 
FROM payment_transactions;
SELECT * 
FROM payment_transactions
LIMIT 5;
DESCRIBE payment_transactions;
SELECT Network_Type, COUNT(*) AS Total_Transactions
FROM payment_transactions
GROUP BY Network_Type;
SELECT
    Transaction_Status,
    COUNT(*) AS Total_Transactions
FROM payment_transactions
GROUP BY Transaction_Status;
SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) AS Failed_Transactions,
    ROUND(
        SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Failure_Percentage
FROM payment_transactions
GROUP BY Payment_Method
ORDER BY Failure_Percentage DESC;
SELECT
    MONTH(Transaction_date) AS Transaction_Month,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions
FROM payment_transactions
GROUP BY MONTH(Transaction_date)
ORDER BY Transaction_Month;
USE Digital_Payment_Analytics;
SELECT
    Bank_Name,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) AS Failed_Transactions,
    ROUND(
        SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Failure_Percentage
FROM payment_transactions
GROUP BY Bank_Name
ORDER BY Failure_Percentage DESC;
SELECT
    Failure_Reason,
    COUNT(*) AS Total_Failures,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*)
        FROM payment_transactions
        WHERE Transaction_Status = 'Failed'), 2
    ) AS Failure_Percentage
FROM payment_transactions
WHERE Transaction_Status = 'Failed'
GROUP BY Failure_Reason
ORDER BY Total_Failures DESC;
SELECT
    HOUR(Transaction_Time) AS Transaction_Hour,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) AS Failed_Transactions
FROM payment_transactions
GROUP BY HOUR(Transaction_Time)
ORDER BY Failed_Transactions DESC;
SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Payment_Method
ORDER BY Average_Transaction_Amount DESC;
SELECT
    Location,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value
FROM payment_transactions
GROUP BY Location
ORDER BY Total_Transaction_Value DESC;
SELECT
    Payment_Gateway,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Success' THEN 1 ELSE 0 END) AS Successful_Transactions,
    ROUND(
        SUM(CASE WHEN Transaction_Status = 'Success' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Success_Rate,
    ROUND(AVG(Processing_Time), 2) AS Average_Processing_Time
FROM payment_transactions
GROUP BY Payment_Gateway
ORDER BY Success_Rate DESC;
SELECT
    Device_Type,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) AS Failed_Transactions,
    ROUND(
        SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Failure_Percentage
FROM payment_transactions
GROUP BY Device_Type
ORDER BY Failure_Percentage DESC;

USE Digital_Payment_Analytics;
SELECT COUNT(*) 
FROM payment_transactions;
SELECT DATABASE();
SELECT
    Transaction_Status,
    COUNT(*) AS Total_Transactions,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM payment_transactions),
        2
    ) AS Status_Percentage
FROM payment_transactions
GROUP BY Transaction_Status
ORDER BY Status_Percentage DESC;
SELECT
    MONTH(Transaction_date) AS Transaction_Month,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions
FROM payment_transactions
GROUP BY MONTH(Transaction_date)
ORDER BY Transaction_Month;
SELECT
    MONTH(Transaction_date) AS Transaction_Month,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Success' THEN 1
        ELSE 0
    END) AS Successful_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Success' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Success_Rate
FROM payment_transactions
GROUP BY MONTH(Transaction_date)
ORDER BY Success_Rate DESC;
SELECT
    Merchant_Category,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Percentage
FROM payment_transactions
GROUP BY Merchant_Category
ORDER BY Failure_Percentage DESC;
SELECT
    Network_Type,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Percentage
FROM payment_transactions
GROUP BY Network_Type
ORDER BY Failure_Percentage DESC;
SELECT
    Bank_Name,
    COUNT(*) AS Total_Transactions,
    ROUND(AVG(Processing_Time), 2) AS Average_Processing_Time
FROM payment_transactions
GROUP BY Bank_Name
ORDER BY Average_Processing_Time DESC;
SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Payment_Method
ORDER BY Total_Transaction_Value DESC;
SELECT
    Merchant_Category,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Merchant_Category
ORDER BY Total_Transaction_Value DESC;
SELECT
    Device_Type,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Device_Type
ORDER BY Total_Transaction_Value DESC;
SELECT
    Device_Type,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Device_Type
ORDER BY Total_Transaction_Value DESC;
SELECT
    Location,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Location
ORDER BY Total_Transaction_Value DESC;
SELECT
    Network_Type,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
GROUP BY Network_Type
ORDER BY Total_Transaction_Value DESC;
SHOW TABLES;
SELECT * FROM payment_gateway_info;
INSERT INTO payment_gateway_info (Payment_Gateway)
SELECT DISTINCT Payment_Gateway
FROM payment_transactions;
SELECT * FROM payment_gateway_info;
SELECT
    p.Transaction_ID,
    p.Payment_Gateway,
    g.Gateway_ID,
    p.Transaction_Amount,
    p.Transaction_Status
FROM payment_transactions p
INNER JOIN payment_gateway_info g
ON p.Payment_Gateway = g.Payment_Gateway
LIMIT 10;
SELECT
    g.Payment_Gateway,
    COUNT(p.Transaction_ID) AS Total_Transactions,
    SUM(CASE
        WHEN p.Transaction_Status = 'Success' THEN 1
        ELSE 0
    END) AS Successful_Transactions,
    SUM(CASE
        WHEN p.Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions
FROM payment_gateway_info g
INNER JOIN payment_transactions p
ON g.Payment_Gateway = p.Payment_Gateway
GROUP BY g.Payment_Gateway
ORDER BY Total_Transactions DESC;
SELECT
    g.Gateway_ID,
    g.Payment_Gateway,
    COUNT(p.Transaction_ID) AS Total_Transactions,
    ROUND(AVG(p.Transaction_Amount), 2) AS Average_Amount
FROM payment_gateway_info g
LEFT JOIN payment_transactions p
ON g.Payment_Gateway = p.Payment_Gateway
GROUP BY
    g.Gateway_ID,
    g.Payment_Gateway
ORDER BY Total_Transactions DESC;
SELECT
    g.Gateway_ID,
    g.Payment_Gateway,
    COUNT(p.Transaction_ID) AS Total_Transactions,
    ROUND(AVG(p.Transaction_Amount), 2) AS Average_Amount
FROM payment_gateway_info g
LEFT JOIN payment_transactions p
ON g.Payment_Gateway = p.Payment_Gateway
GROUP BY
    g.Gateway_ID,
    g.Payment_Gateway
ORDER BY Total_Transactions DESC;
SELECT
    Transaction_ID,
    Transaction_Amount,
    CASE
        WHEN Transaction_Amount < 10000 THEN 'Low Amount'
        WHEN Transaction_Amount BETWEEN 10000 AND 30000 THEN 'Medium Amount'
        ELSE 'High Amount'
    END AS Amount_Category
FROM payment_transactions
LIMIT 15;
SELECT
    CASE
        WHEN Transaction_Amount < 10000 THEN 'Low Amount'
        WHEN Transaction_Amount BETWEEN 10000 AND 30000 THEN 'Medium Amount'
        ELSE 'High Amount'
    END AS Amount_Category,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Amount
FROM payment_transactions
GROUP BY Amount_Category
ORDER BY Total_Transactions DESC;
SELECT
    Transaction_ID,
    Transaction_Amount,
    Payment_Method,
    Transaction_Status
FROM payment_transactions
WHERE Transaction_Amount > (
    SELECT AVG(Transaction_Amount)
    FROM payment_transactions
)
LIMIT 15;
SELECT AVG(Transaction_Amount)
FROM payment_transactions;
SELECT
    Payment_Method,
    COUNT(*) AS Above_Average_Transactions,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount
FROM payment_transactions
WHERE Transaction_Amount > (
    SELECT AVG(Transaction_Amount)
    FROM payment_transactions
)
GROUP BY Payment_Method
ORDER BY Above_Average_Transactions DESC;

WITH payment_summary AS (
    SELECT
        Payment_Method,
        COUNT(*) AS Total_Transactions,
        ROUND(AVG(Transaction_Amount), 2) AS Average_Amount
    FROM payment_transactions
    GROUP BY Payment_Method
)
SELECT
    Payment_Method,
    Total_Transactions,
    Average_Amount
FROM payment_summary
ORDER BY Average_Amount DESC;

SELECT
    Payment_Method,
    Transaction_ID,
    Transaction_Amount,
    Transaction_Rank
FROM (
    SELECT
        Payment_Method,
        Transaction_ID,
        Transaction_Amount,
        RANK() OVER (
            PARTITION BY Payment_Method
            ORDER BY Transaction_Amount DESC
        ) AS Transaction_Rank
    FROM payment_transactions
) AS ranked_transactions
WHERE Transaction_Rank <= 3
ORDER BY Payment_Method, Transaction_Rank;

SELECT
    Payment_Method,
    Transaction_ID,
    Transaction_Amount,
    DENSE_RANK() OVER (
        PARTITION BY Payment_Method
        ORDER BY Transaction_Amount DESC
    ) AS `Dense_Rank`
FROM payment_transactions
ORDER BY Payment_Method, `Dense_Rank`
LIMIT 20;

USE Digital_Payment_Analytics;
SELECT DATABASE();
SELECT
    Transaction_date,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Success'
        THEN 1 ELSE 0 END) AS Successful_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0 END) AS Failed_Transactions
FROM payment_transactions
GROUP BY Transaction_date
ORDER BY Transaction_date;

SELECT
    Transaction_date,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate_Percentage
FROM payment_transactions
GROUP BY Transaction_date
ORDER BY Failure_Rate_Percentage DESC;

SELECT
    DAYNAME(Transaction_date) AS Day_Name,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Success'
        THEN 1 ELSE 0
    END) AS Successful_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions
FROM payment_transactions
GROUP BY DAYOFWEEK(Transaction_date), DAYNAME(Transaction_date)
ORDER BY DAYOFWEEK(Transaction_date);
SELECT
    DAYNAME(Transaction_date) AS Day_Name,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY DAYOFWEEK(Transaction_date), DAYNAME(Transaction_date)
ORDER BY Failure_Rate DESC;

SELECT
    HOUR(Transaction_Time) AS Transaction_Hour,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Success'
        THEN 1 ELSE 0
    END) AS Successful_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions
FROM payment_transactions
GROUP BY HOUR(Transaction_Time)
ORDER BY Transaction_Hour;

SELECT
    HOUR(Transaction_Time) AS Transaction_Hour,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY HOUR(Transaction_Time)
ORDER BY Failure_Rate DESC;

SELECT
    Merchant_Category,
    Transaction_Status,
    COUNT(*) AS Total_Transactions
FROM payment_transactions
GROUP BY Merchant_Category, Transaction_Status
ORDER BY Merchant_Category, Total_Transactions DESC;

SELECT
    Customer_ID,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Amount
FROM payment_transactions
GROUP BY Customer_ID
ORDER BY Failed_Transactions DESC
LIMIT 10;

SELECT
    Customer_ID,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed'
        THEN 1 ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY Customer_ID
HAVING COUNT(*) >= 10
ORDER BY Failure_Rate DESC
LIMIT 10;

SELECT
    Payment_Method,
    COUNT(*) AS Total_Failed_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Failed_Amount,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Failed_Amount
FROM payment_transactions
WHERE Transaction_Status = 'Failed'
AND Transaction_Amount > 30000
GROUP BY Payment_Method
ORDER BY Total_Failed_Transactions DESC;