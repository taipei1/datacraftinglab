SELECT
    b.isbn,
    b.title,
    b.author,
    b.publisher,
    COUNT(*)                          AS rating_count,
    ROUND(AVG(f.rating), 2)           AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
GROUP BY b.isbn, b.title, b.author, b.publisher
HAVING COUNT(*) >= 2
ORDER BY avg_rating DESC, rating_count DESC
LIMIT 10
