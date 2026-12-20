-- Xom Data · Scoring when the money is still sitting in the cart
-- Problem: https://xomdata.com/practice/hard-rfm-011
-- Solved: 2026-12-20

WITH agg AS (
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.order_id)                    AS order_count,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent --xử lý null bằng COALESCE
    FROM orders o
    LEFT JOIN order_items oi
           ON oi.order_id = o.order_id
          AND oi.quantity IS NOT NULL          -- bỏ qua dòng hàng lỗi, kết hợp điều kiện trong JOIN
    WHERE o.order_date <= '2024-06-30'         -- chỉ tính đơn đã xảy ra tại mốc
    GROUP BY o.customer_id
),
ranked AS (
    SELECT
        customer_id,
        order_count,
        total_spent,
        NTILE(5) OVER (
            ORDER BY total_spent DESC, customer_id ASC
        ) AS bucket                              -- 1 = nhóm tốt nhất
    FROM agg
)
SELECT
    customer_id,
    order_count,
    total_spent,
    6 - bucket AS m_score                        -- nhóm 1 → 5 điểm, nhóm 5 → 1 điểm
FROM ranked;
