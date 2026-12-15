SELECT
    c.customer_name,
    c.country,
    COUNT(DISTINCT f.order_id)    AS order_count,
    SUM(f.quantity)               AS items_sold,
    ROUND(SUM(f.line_amount), 2)  AS revenue
FROM {{ ref('fact_order_line') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_id = f.customer_id
GROUP BY c.customer_id, c.customer_name, c.country
ORDER BY revenue DESC
LIMIT 10
