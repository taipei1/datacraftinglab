
  
    

  create  table "northwind_dbt"."dbt_marts"."fact_order_line__dbt_tmp"
  
  
    as
  
  (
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
FROM "northwind_dbt"."dbt_staging"."stg_orderdetails" od
JOIN "northwind_dbt"."dbt_staging"."stg_orders" o ON o.order_id = od.order_id
JOIN "northwind_dbt"."dbt_marts"."dim_product" p ON p.product_id = od.product_id
  );
  