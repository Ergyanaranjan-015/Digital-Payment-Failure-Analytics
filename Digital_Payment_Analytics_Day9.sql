WITH monthly_summary AS (
    SELECT
        MONTH(Transaction_date) AS Month_Number,
        MONTHNAME(Transaction_date) AS Month_Name,
        COUNT(*) AS Total_Transactions,
        SUM(CASE
            WHEN Transaction_Status = 'Success'
            THEN 1 ELSE 0
        END) AS Successful_Transactions,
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
    GROUP BY MONTH(Transaction_date),
             MONTHNAME(Transaction_date)
),
monthly_comparison AS (
    SELECT *,
        LAG(Failure_Rate) OVER (
            ORDER BY Month_Number
        ) AS Previous_Month_Failure_Rate
    FROM monthly_summary
)
SELECT
    Month_Name,
    Total_Transactions,
    Successful_Transactions,
    Failed_Transactions,
    Failure_Rate,
    Previous_Month_Failure_Rate,
    ROUND(
        Failure_Rate - Previous_Month_Failure_Rate, 2
    ) AS Failure_Rate_Change
FROM monthly_comparison
ORDER BY Month_Number;

SELECT
    MONTHNAME(Transaction_date) AS Month_Name,
    MONTH(Transaction_date) AS Month_Number,
    COUNT(*) AS Monthly_Transactions,
    SUM(COUNT(*)) OVER (
        ORDER BY MONTH(Transaction_date)
    ) AS Cumulative_Transactions
FROM payment_transactions
GROUP BY
    MONTH(Transaction_date),
    MONTHNAME(Transaction_date)
ORDER BY Month_Number;

SELECT
    Month_Name,
    Total_Transactions,
    Successful_Transactions,
    Success_Rate,
    RANK() OVER (
        ORDER BY Success_Rate DESC
    ) AS Success_Rank
FROM (
    SELECT
        MONTHNAME(Transaction_date) AS Month_Name,
        COUNT(*) AS Total_Transactions,
        SUM(CASE
            WHEN Transaction_Status = 'Success'
            THEN 1 ELSE 0
        END) AS Successful_Transactions,
        ROUND(
            SUM(CASE
                WHEN Transaction_Status = 'Success'
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(*), 2
        ) AS Success_Rate
    FROM payment_transactions
    GROUP BY MONTH(Transaction_date), MONTHNAME(Transaction_date)
) AS monthly_data
ORDER BY Success_Rank;

SELECT
    Payment_Method,
    Total_Transactions,
    Failed_Transactions,
    Failure_Rate,
    DENSE_RANK() OVER (
        ORDER BY Failure_Rate DESC
    ) AS Failure_Rank
FROM (
    SELECT
        Payment_Method,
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
    GROUP BY Payment_Method
) AS method_data
ORDER BY Failure_Rank;

SELECT
    Bank_Name,
    Total_Transactions,
    Average_Processing_Time,
    RANK() OVER (
        ORDER BY Average_Processing_Time ASC
    ) AS Processing_Rank
FROM (
    SELECT
        Bank_Name,
        COUNT(*) AS Total_Transactions,
        ROUND(AVG(Processing_Time), 2)
            AS Average_Processing_Time
    FROM payment_transactions
    GROUP BY Bank_Name
) AS bank_data
ORDER BY Processing_Rank;SELECT
    Bank_Name,
    Total_Transactions,
    Average_Processing_Time,
    RANK() OVER (
        ORDER BY Average_Processing_Time ASC
    ) AS Processing_Rank
FROM (
    SELECT
        Bank_Name,
        COUNT(*) AS Total_Transactions,
        ROUND(AVG(Processing_Time), 2)
            AS Average_Processing_Time
    FROM payment_transactions
    GROUP BY Bank_Name
) AS bank_data
ORDER BY Processing_Rank;

SELECT
    Customer_ID,
    Total_Transactions,
    Total_Transaction_Value,
    DENSE_RANK() OVER (
        ORDER BY Total_Transaction_Value DESC
    ) AS Customer_Rank
FROM (
    SELECT
        Customer_ID,
        COUNT(*) AS Total_Transactions,
        ROUND(SUM(Transaction_Amount), 2)
            AS Total_Transaction_Value
    FROM payment_transactions
    GROUP BY Customer_ID
) AS customer_data
ORDER BY Customer_Rank
LIMIT 10;

SELECT
    Payment_Gateway,
    Total_Transactions,
    Successful_Transactions,
    Success_Rate,
    DENSE_RANK() OVER (
        ORDER BY Success_Rate DESC
    ) AS Gateway_Rank
FROM (
    SELECT
        Payment_Gateway,
        COUNT(*) AS Total_Transactions,
        SUM(CASE
            WHEN Transaction_Status = 'Success'
            THEN 1 ELSE 0
        END) AS Successful_Transactions,
        ROUND(
            SUM(CASE
                WHEN Transaction_Status = 'Success'
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(*), 2
        ) AS Success_Rate
    FROM payment_transactions
    GROUP BY Payment_Gateway
) AS gateway_data
ORDER BY Gateway_Rank;

SELECT
    Location,
    Total_Transactions,
    Total_Transaction_Value,
    DENSE_RANK() OVER (
        ORDER BY Total_Transaction_Value DESC
    ) AS Location_Rank
FROM (
    SELECT
        Location,
        COUNT(*) AS Total_Transactions,
        ROUND(SUM(Transaction_Amount), 2)
            AS Total_Transaction_Value
    FROM payment_transactions
    GROUP BY Location
) AS location_data
ORDER BY Location_Rank;

WITH transaction_quartiles AS (
    SELECT
        Transaction_ID,
        Transaction_Amount,
        NTILE(4) OVER (
            ORDER BY Transaction_Amount
        ) AS Amount_Quartile
    FROM payment_transactions
)
SELECT
    Amount_Quartile,
    COUNT(*) AS Total_Transactions,
    ROUND(MIN(Transaction_Amount), 2) AS Minimum_Amount,
    ROUND(MAX(Transaction_Amount), 2) AS Maximum_Amount,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Amount
FROM transaction_quartiles
GROUP BY Amount_Quartile
ORDER BY Amount_Quartile;

SELECT
    CASE
        WHEN Transaction_Amount < 10000 THEN 'Low Value'
        WHEN Transaction_Amount < 25000 THEN 'Medium Value'
        ELSE 'High Value'
    END AS Amount_Category,
    COUNT(*) AS Total_Failed_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Failed_Amount,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Failed_Amount
FROM payment_transactions
WHERE Transaction_Status = 'Failed'
GROUP BY Amount_Category
ORDER BY Total_Failed_Amount DESC;

SELECT
    Customer_ID,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Success' THEN 1
        ELSE 0
    END) AS Successful_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY Customer_ID
HAVING COUNT(*) >= 10
ORDER BY Failure_Rate DESC
LIMIT 10;

SELECT
    Payment_Gateway,
    Bank_Name,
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
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY Payment_Gateway, Bank_Name
HAVING COUNT(*) >= 100
ORDER BY Failure_Rate DESC
LIMIT 15;

SELECT
    MONTH(Transaction_date) AS Month_Number,
    MONTHNAME(Transaction_date) AS Month_Name,
    COUNT(*) AS High_Value_Failed_Count,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Failed_Amount,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Failed_Amount
FROM payment_transactions
WHERE Transaction_Status = 'Failed'
  AND Transaction_Amount > 30000
GROUP BY
    MONTH(Transaction_date),
    MONTHNAME(Transaction_date)
ORDER BY Month_Number;

SELECT
    Device_Type,
    Network_Type,
    COUNT(*) AS Total_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Success' THEN 1
        ELSE 0
    END) AS Successful_Transactions,
    SUM(CASE
        WHEN Transaction_Status = 'Failed' THEN 1
        ELSE 0
    END) AS Failed_Transactions,
    ROUND(
        SUM(CASE
            WHEN Transaction_Status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Failure_Rate
FROM payment_transactions
GROUP BY Device_Type, Network_Type
ORDER BY Failure_Rate DESC;

SELECT
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Success' THEN 1 ELSE 0 END)
        AS Successful_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END)
        AS Failed_Transactions,
    SUM(CASE WHEN Transaction_Status = 'Pending' THEN 1 ELSE 0 END)
        AS Pending_Transactions,
    ROUND(SUM(Transaction_Amount), 2) AS Total_Transaction_Value,
    ROUND(AVG(Transaction_Amount), 2) AS Average_Transaction_Amount,
    ROUND(AVG(Processing_Time), 2) AS Average_Processing_Time,
    ROUND(
        SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Overall_Failure_Rate
FROM payment_transactions;