
  create view "northwind_dbt"."dbt_staging"."stg_orderdetails__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(orderdetailid)::INT AS order_detail_id,
    TRIM(orderid)::INT       AS order_id,
    TRIM(productid)::INT     AS product_id,
    TRIM(quantity)::INT      AS quantity
FROM "northwind_dbt"."bronze"."orderdetails"
  );