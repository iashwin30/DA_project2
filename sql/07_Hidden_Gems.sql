-- ==========================================================
-- Business Question 7:
-- Which categories have high ratings but surprisingly low review counts?
--
-- Objective:
-- Find quality products with low customer awareness.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

WITH category_medians AS (
    SELECT
        category,
        PERCENTILE_CONT(rating_count, 0.5) OVER (PARTITION BY category) as median_reviews
    FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
    WHERE rating_count IS NOT NULL
)
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.rating,
    p.rating_count,
    cm.median_reviews as category_median_reviews,
    ROUND(p.actual_price, 2) as price,
    p.sentiment,
    ROUND(p.discount_percentage * 100, 1) as discount_pct,
    CASE
        WHEN p.rating >= 4.5 AND p.rating_count < cm.median_reviews THEN '🌟 Premium Hidden Gem'
        WHEN p.rating >= 4.0 AND p.rating_count < cm.median_reviews THEN '⭐ Good Hidden Gem'
        ELSE 'Not a Hidden Gem'
    END as gem_status
FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis` p
JOIN category_medians cm ON p.category = cm.category
WHERE p.rating >= 4.0
    AND p.rating_count < cm.median_reviews
    AND p.sentiment = 'Positive'
ORDER BY p.rating DESC, p.rating_count DESC
LIMIT 20;