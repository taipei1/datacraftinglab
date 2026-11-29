SELECT
    c.country,
    COUNT(DISTINCT f.order_id)   AS order_count,
    ROUND(SUM(f.line_amount), 2) AS revenue
FROM {{ ref('fact_order_line') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_id = f.customer_id
GROUP BY c.country
ORDER BY revenue DESC
