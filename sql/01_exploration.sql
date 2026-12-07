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