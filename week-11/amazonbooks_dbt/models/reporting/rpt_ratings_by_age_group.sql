SELECT
    u.age_group,
    COUNT(*)                          AS rating_count,
    COUNT(DISTINCT f.user_id)         AS users_count,
    ROUND(AVG(f.rating), 2)           AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
GROUP BY u.age_group
ORDER BY u.age_group
