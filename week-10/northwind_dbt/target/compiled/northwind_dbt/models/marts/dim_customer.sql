SELECT
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country
FROM "northwind_dbt"."dbt_staging"."stg_customers"