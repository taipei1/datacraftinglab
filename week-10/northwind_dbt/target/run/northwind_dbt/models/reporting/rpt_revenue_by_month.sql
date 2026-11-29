
  create view "northwind_dbt"."dbt_reporting"."rpt_revenue_by_month__dbt_tmp"
    
    
  as (
    SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS order_month,
    COUNT(DISTINCT f.order_id)             AS order_count,
    SUM(f.quantity)                        AS items_sold,
    ROUND(SUM(f.line_amount), 2)           AS revenue
FROM "northwind_dbt"."dbt_marts"."fact_order_line" f
JOIN "northwind_dbt"."dbt_marts"."dim_date" d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)
ORDER BY order_month
  );