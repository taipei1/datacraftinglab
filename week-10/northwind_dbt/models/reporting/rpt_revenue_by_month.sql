SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS order_month,
    COUNT(DISTINCT f.order_id)             AS order_count,
    SUM(f.quantity)                        AS items_sold,
    ROUND(SUM(f.line_amount), 2)           AS revenue
FROM {{ ref('fact_order_line') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)
ORDER BY order_month
