-- Xom Data · How long before a customer decides to come back a second time
-- Problem: https://xomdata.com/practice/medium-gap-002
-- Solved: 2026-12-19

WITH ranked AS (
    SELECT
        customer_id,
        order_date::DATE AS order_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date::DATE, order_id
        ) AS rn
    FROM orders
),
first_two AS (
    SELECT
        customer_id,
        MAX(CASE WHEN rn = 1 THEN order_date END) AS first_order_date,
        MAX(CASE WHEN rn = 2 THEN order_date END) AS second_order_date
    FROM ranked
    WHERE rn <= 2
    GROUP BY customer_id
    HAVING COUNT(*) = 2
)
SELECT 
    customer_id,
    first_order_date,
    second_order_date,
    (second_order_date - first_order_date) AS days_between
FROM first_two
ORDER BY days_between, customer_id;
