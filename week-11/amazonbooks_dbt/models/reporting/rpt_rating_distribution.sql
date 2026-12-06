SELECT
    rating,
    COUNT(*)                                                AS rating_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    )                                                       AS share_pct
FROM {{ ref('fact_rating') }}
GROUP BY rating
ORDER BY rating
