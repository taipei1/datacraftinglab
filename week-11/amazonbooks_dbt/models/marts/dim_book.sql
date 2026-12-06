-- Knižná dimenzia (SCD Type 1): jedna verzia na ISBN.
SELECT
    isbn,
    title,
    author,
    release_year,
    CASE
        WHEN release_year IS NULL THEN 'unknown'
        ELSE (release_year / 10 * 10)::TEXT || 's'
    END AS release_decade,
    publisher
FROM {{ ref('stg_books') }}
