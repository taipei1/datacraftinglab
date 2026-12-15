SELECT
    e.full_name,
    COUNT(DISTINCT f.order_id)    AS order_count,
    ROUND(SUM(f.line_amount), 2)  AS revenue
FROM {{ ref('fact_order_line') }} f
JOIN {{ ref('dim_employee') }} e ON e.employee_id = f.employee_id
GROUP BY e.employee_id, e.full_name
ORDER BY revenue DESC
