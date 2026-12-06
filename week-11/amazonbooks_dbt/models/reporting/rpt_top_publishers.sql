SELECT
    b.publisher,
    COUNT(*)                          AS rating_count,
    COUNT(DISTINCT b.isbn)            AS books_count,
    ROUND(AVG(f.rating), 2)           AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
GROUP BY b.publisher
HAVING COUNT(*) >= 20
ORDER BY rating_count DESC
LIMIT 10
