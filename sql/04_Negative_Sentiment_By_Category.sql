-- ==========================================================
-- Business Question 4:
-- Which product categories receive the highest percentage of negative customer reviews?
--
-- Objective:
-- Analyze customer sentiment across product categories to identify
-- those with the highest share of negative reviews and uncover
-- the factors that may be contributing to customer dissatisfaction.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

SELECT
    category,
    COUNT(DISTINCT product_id) as total_products,
    COUNT(*) as total_reviews,
    COUNTIF(sentiment = 'Negative') as negative_reviews,
    COUNTIF(sentiment = 'Positive') as positive_reviews,
    COUNTIF(sentiment = 'Neutral') as neutral_reviews,
    ROUND(100 * COUNTIF(sentiment = 'Negative') / COUNT(*), 2) as negative_pct,
    ROUND(AVG(rating), 2) as avg_rating,
    ROUND(AVG(CASE WHEN sentiment = 'Negative' THEN rating END), 2) as avg_rating_negative_reviews,
    ROUND(AVG(CASE WHEN sentiment = 'Positive' THEN rating END), 2) as avg_rating_positive_reviews,
    ROUND(AVG(discount_percentage) * 100, 2) as avg_discount_pct
FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
WHERE sentiment IS NOT NULL AND category IS NOT NULL
GROUP BY category
HAVING COUNTIF(sentiment = 'Negative') > 0
ORDER BY negative_pct DESC;