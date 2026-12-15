-- SCD Type 2: aktuálna verzia zákazníka je riadok bez dbt_valid_to.
SELECT
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country,
    dbt_valid_from AS valid_from,
    dbt_valid_to   AS valid_to
FROM {{ ref('customer_snapshot') }}
WHERE dbt_valid_to IS NULL
