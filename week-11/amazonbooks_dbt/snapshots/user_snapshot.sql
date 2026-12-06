{% snapshot user_snapshot %}

{{ config(
    target_schema='snapshots',
    unique_key='user_id',
    strategy='check',
    check_cols=['first_name', 'last_name', 'age', 'gender',
                'occupation_id', 'education_id']
) }}

SELECT * FROM {{ ref('stg_users') }}

{% endsnapshot %}
