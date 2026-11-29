
  create view "northwind_dbt"."dbt_reporting"."rpt_revenue_by_country__dbt_tmp"
    
    
  as (
    SELECT
    c.country,
    COUNT(DISTINCT f.order_id)   AS order_count,
    ROUND(SUM(f.line_amount), 2) AS revenue
FROM "northwind_dbt"."dbt_marts"."fact_order_line" f
JOIN "northwind_dbt"."dbt_marts"."dim_customer" c ON c.customer_id = f.customer_id
GROUP BY c.country
ORDER BY revenue DESC
  );