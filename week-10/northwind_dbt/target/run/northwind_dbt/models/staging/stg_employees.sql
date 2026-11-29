
  create view "northwind_dbt"."dbt_staging"."stg_employees__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(employeeid)::INT        AS employee_id,
    TRIM(lastname)               AS last_name,
    TRIM(firstname)              AS first_name,
    TRIM(firstname) || ' ' || TRIM(lastname) AS full_name,
    TRIM(birthdate)::TIMESTAMP   AS birth_date,
    TRIM(photo)                  AS photo,
    TRIM(notes)                  AS notes
FROM "northwind_dbt"."bronze"."employees"
  );