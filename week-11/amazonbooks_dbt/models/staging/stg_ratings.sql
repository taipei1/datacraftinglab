SELECT
    TRIM(isbn)                    AS isbn,
    TRIM(user_id)::INT            AS user_id,
    TRIM(rating)::INT             AS rating,
    TRIM(rating_ts)::TIMESTAMP    AS rating_ts
FROM {{ source('bronze', 'ratings') }}
