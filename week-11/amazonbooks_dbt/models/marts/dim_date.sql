-- Kalendárna dimenzia pre obdobie hodnotení (SCD Type 0).
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT   AS date_id,
    d::DATE                       AS full_date,
    EXTRACT(DAY FROM d)::INT      AS day,
    EXTRACT(MONTH FROM d)::INT    AS month,
    EXTRACT(QUARTER FROM d)::INT  AS quarter,
    EXTRACT(YEAR FROM d)::INT     AS year,
    TRIM(TO_CHAR(d, 'Day'))       AS day_name,
    TRIM(TO_CHAR(d, 'Month'))     AS month_name,
    EXTRACT(ISODOW FROM d)::INT IN (6, 7) AS is_weekend
FROM GENERATE_SERIES(
    (SELECT MIN(rating_ts)::DATE FROM {{ ref('stg_ratings') }}),
    (SELECT MAX(rating_ts)::DATE FROM {{ ref('stg_ratings') }}),
    INTERVAL '1 day'
) AS gs(d)
