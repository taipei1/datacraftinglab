
  create view "northwind_dbt"."dbt_staging"."stg_shippers__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(shipperid)::INT  AS shipper_id,
    TRIM(shippername)     AS shipper_name,
    TRIM(phone)           AS phone
FROM "northwind_dbt"."bronze"."shippers"
  );