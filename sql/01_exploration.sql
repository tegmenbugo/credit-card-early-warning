-- 01_exploration.sql
-- First look at the UCI credit card data

-- Total number of customers
SELECT COUNT(*) FROM uci_raw;

-- How many customers defaulted?
SELECT DEFAULT_NEXT_MONTH, COUNT(*) AS customer_num
FROM uci_raw
GROUP BY DEFAULT_NEXT_MONTH;

-- Default rate by latest payment status (PAY_1)
SELECT PAY_1,
       COUNT(*) AS customer_num,
       ROUND(AVG(DEFAULT_NEXT_MONTH) * 100, 1) AS default_rate_pct
FROM uci_raw
GROUP BY PAY_1
ORDER BY PAY_1;

-- Where do the defaulters come from?
SELECT PAY_1, COUNT(*) AS defaulters
FROM uci_raw
WHERE DEFAULT_NEXT_MONTH = 1
GROUP BY PAY_1
ORDER BY PAY_1;

-- Number of people for each education level
SELECT  COUNT(*), EDUCATION
FROM uci_raw
GROUP BY EDUCATION;

-- Number of people for each maritial status
SELECT  COUNT(*), MARRIAGE
FROM uci_raw
GROUP BY MARRIAGE;

-- How many customers have a negative, zero or positive latest bill?
SELECT CASE
           WHEN BILL_AMT1 < 0 THEN 'NEGATIVE'
           WHEN BILL_AMT1 > 0 THEN 'POSITIVE'
           ELSE 'ZERO'
       END AS bill_sign,
       COUNT(*) AS customer_num
FROM uci_raw
GROUP BY CASE
             WHEN BILL_AMT1 < 0 THEN 'NEGATIVE'
             WHEN BILL_AMT1 > 0 THEN 'POSITIVE'
             ELSE 'ZERO'
         END;
