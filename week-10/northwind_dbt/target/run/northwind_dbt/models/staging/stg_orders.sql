
  create view "northwind_dbt"."dbt_staging"."stg_orders__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(orderid)::INT         AS order_id,
    TRIM(customerid)::INT      AS customer_id,
    TRIM(employeeid)::INT      AS employee_id,
    TRIM(orderdate)::TIMESTAMP AS order_date,
    TRIM(shipperid)::INT       AS shipper_id
FROM "northwind_dbt"."bronze"."orders"
  );