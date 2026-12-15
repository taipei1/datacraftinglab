{% snapshot customer_snapshot %}

{{ config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=['customer_name', 'contact_name', 'address', 'city', 'postal_code', 'country']
) }}

SELECT * FROM {{ ref('stg_customers') }}

{% endsnapshot %}
