
  create view "northwind_dbt"."dbt_staging"."stg_suppliers__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(supplierid)::INT  AS supplier_id,
    TRIM(suppliername)     AS supplier_name,
    TRIM(contactname)      AS contact_name,
    TRIM(address)          AS address,
    TRIM(city)             AS city,
    TRIM(postalcode)       AS postal_code,
    TRIM(country)          AS country,
    TRIM(phone)            AS phone
FROM "northwind_dbt"."bronze"."suppliers"
  );