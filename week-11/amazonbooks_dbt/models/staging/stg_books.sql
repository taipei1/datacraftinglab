WITH ranked AS (
    SELECT
        TRIM(isbn)                                   AS isbn,
        TRIM(title)                                  AS title,
        COALESCE(NULLIF(TRIM(author), ''), 'unknown') AS author,
        NULLIF(TRIM(release_year), '0')::INT         AS release_year,
        COALESCE(NULLIF(TRIM(publisher), ''), 'unknown') AS publisher,
        ROW_NUMBER() OVER (
            PARTITION BY TRIM(isbn)
            ORDER BY _loaded_at DESC, TRIM(title)
        ) AS rn
    FROM {{ source('bronze', 'books') }}
)
SELECT
    isbn,
    title,
    author,
    release_year,
    publisher
FROM ranked
WHERE rn = 1
