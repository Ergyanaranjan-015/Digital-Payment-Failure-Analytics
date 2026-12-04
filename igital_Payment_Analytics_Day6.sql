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