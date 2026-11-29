
  create view "northwind_dbt"."dbt_staging"."stg_customers__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(customerid)::INT   AS customer_id,
    TRIM(customername)      AS customer_name,
    TRIM(contactname)       AS contact_name,
    TRIM(address)           AS address,
    TRIM(city)              AS city,
    TRIM(postalcode)        AS postal_code,
    TRIM(country)           AS country
FROM "northwind_dbt"."bronze"."customers"
  );