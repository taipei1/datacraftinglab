SELECT
    DATE_TRUNC('month', rating_ts)::DATE AS rating_month,
    COUNT(*)                             AS rating_count,
    COUNT(DISTINCT user_id)              AS users_count,
    ROUND(AVG(rating), 2)                AS avg_rating
FROM {{ ref('fact_rating') }}
GROUP BY DATE_TRUNC('month', rating_ts)::DATE
ORDER BY rating_month
