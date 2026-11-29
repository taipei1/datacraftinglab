SELECT
    employee_id,
    full_name,
    last_name,
    first_name,
    birth_date
FROM {{ ref('stg_employees') }}
