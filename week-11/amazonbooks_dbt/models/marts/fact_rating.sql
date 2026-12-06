-- Faktová tabuľka na úrovni jednej oceňovacej udalosti (rating).
-- Window functions: priemerné hodnotenie knihy, počet hodnotení používateľa
-- a poradie hodnotenia v rámci knihy.
WITH base AS (
    SELECT
        r.isbn,
        r.user_id,
        r.rating,
        r.rating_ts,
        TO_CHAR(r.rating_ts, 'YYYYMMDD')::INT AS date_id
    FROM {{ ref('stg_ratings') }} r
)
SELECT
    ROW_NUMBER() OVER (ORDER BY rating_ts, user_id, isbn) AS rating_id,
    date_id,
    user_id,
    isbn,
    rating,
    rating_ts,
    ROUND(AVG(rating) OVER (PARTITION BY isbn), 2)        AS book_avg_rating,
    COUNT(*) OVER (PARTITION BY user_id)                  AS user_rating_count,
    RANK() OVER (PARTITION BY isbn ORDER BY rating DESC)  AS rating_rank
FROM base
