
  
    

  create  table "northwind_dbt"."dbt_marts"."dim_shipper__dbt_tmp"
  
  
    as
  
  (
    SELECT
    shipper_id,
    shipper_name,
    phone
FROM "northwind_dbt"."dbt_staging"."stg_shippers"
  );
  