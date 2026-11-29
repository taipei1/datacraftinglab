
  create view "northwind_dbt"."dbt_reporting"."rpt_top_products__dbt_tmp"
    
    
  as (
    SELECT
    p.product_name,
    p.category_name,
    SUM(f.quantity)              AS units_sold,
    ROUND(SUM(f.line_amount), 2) AS revenue
FROM "northwind_dbt"."dbt_marts"."fact_order_line" f
JOIN "northwind_dbt"."dbt_marts"."dim_product" p ON p.product_id = f.product_id
GROUP BY p.product_id, p.product_name, p.category_name
ORDER BY revenue DESC
LIMIT 10
  );