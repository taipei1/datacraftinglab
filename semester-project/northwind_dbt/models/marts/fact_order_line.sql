-- Faktová tabuľka na úrovni jednej položky objednávky.
-- Window functions: poradie riadku v objednávke, celková suma objednávky,
-- podiel riadku na objednávke a poradie riadku podľa hodnoty u zákazníka.
WITH base AS (
    SELECT
        od.order_detail_id,
        od.order_id,
        TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
        o.customer_id,
        od.product_id,
        o.employee_id,
        o.shipper_id,
        od.quantity,
        p.unit_price,
        (od.quantity * p.unit_price)::NUMERIC(12,2) AS line_amount
    FROM {{ ref('stg_orderdetails') }} od
    JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
    JOIN {{ ref('dim_product') }} p ON p.product_id = od.product_id
)
SELECT
    order_detail_id,
    order_id,
    date_id,
    customer_id,
    product_id,
    employee_id,
    shipper_id,
    quantity,
    unit_price,
    line_amount,
    ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY order_detail_id
    ) AS line_number,
    SUM(line_amount) OVER (
        PARTITION BY order_id
    ) AS order_total,
    ROUND(
        line_amount / NULLIF(SUM(line_amount) OVER (PARTITION BY order_id), 0) * 100,
        2
    ) AS line_share_pct,
    DENSE_RANK() OVER (
        PARTITION BY customer_id ORDER BY line_amount DESC
    ) AS customer_line_rank
FROM base
