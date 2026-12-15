-- SCD Type 2: celá história zmien zákazníka.
SELECT
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country,
    dbt_valid_from AS valid_from,
    dbt_valid_to   AS valid_to,
    (dbt_valid_to IS NULL) AS is_current
FROM {{ ref('customer_snapshot') }}
