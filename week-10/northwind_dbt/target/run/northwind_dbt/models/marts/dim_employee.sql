
  
    

  create  table "northwind_dbt"."dbt_marts"."dim_employee__dbt_tmp"
  
  
    as
  
  (
    SELECT
    employee_id,
    full_name,
    last_name,
    first_name,
    birth_date
FROM "northwind_dbt"."dbt_staging"."stg_employees"
  );
  