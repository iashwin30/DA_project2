-- ==========================================================
-- Business Question 10:
-- Category Performance Scorecard: Which categories win on price, ratings, and sentiment?
--
-- Objective:
-- Evaluate category performance across price, ratings, positive sentiment, and review volume.
-- Rank categories based on their performance across each individual metric.
-- Identify top-performing categories using a combined composite score.
-- Classify categories into performance tiers to simplify business interpretation.
-- Identify improvement opportunities by comparing pricing, customer satisfaction, and engagement.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

--creating a catergory matrics

WITH category_metrics AS (
    SELECT
        category,
        COUNT(DISTINCT product_id) AS total_products,
        ROUND(AVG(actual_price),2) AS avg_price,
        ROUND(AVG(rating),2) AS avg_rating,
        ROUND(AVG(rating_count),2) AS avg_review_count,
        ROUND(100 * COUNTIF(sentiment = 'Positive') / COUNT(*), 1) as positive_sentiment_pct,
        ROUND(AVG(discount_percentage) * 100, 2) as avg_discount_pct,
        ROUND(AVG(review_length), 0) as avg_review_length
    FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
    WHERE
    category IS NOT NULL AND
    sentiment IS NOT NULL
    GROUP BY category
),
    -- creating a ranked metrics
ranked_metrics AS (
    SELECT
        category,
        total_products,
        avg_price,
        avg_rating,
        avg_review_count,
        positive_sentiment_pct,
        avg_discount_pct,
        avg_review_length,
        -- Lower price =better value
        RANK() OVER (ORDER BY avg_price ASC) as price_rank,
        RANK() OVER (ORDER BY avg_rating DESC) as rating_rank,
        -- -- Higher positive sentiment = better
        RANK() OVER (ORDER BY positive_sentiment_pct DESC) as sentiment_rank,
        ---- Higher review volume = stronger engagement
        RANK() OVER (ORDER BY avg_review_count DESC) as review_volume_rank
    FROM category_metrics
)
SELECT
    category,
    total_products,
    ROUND(avg_price, 2) as avg_price,
    price_rank,
    ROUND(avg_rating, 2) as avg_rating,
    rating_rank,
    ROUND(positive_sentiment_pct, 1) as positive_sentiment_pct,
    sentiment_rank,
    ROUND(avg_review_count, 0) as avg_review_count,
    review_volume_rank,
    ROUND(avg_discount_pct, 1) as avg_discount_pct,
    ROUND(avg_review_length, 0) as avg_review_length,
    ROUND((price_rank + rating_rank + sentiment_rank + review_volume_rank) / 4.0, 1) as composite_score,
    CASE
        WHEN (price_rank + rating_rank + sentiment_rank + review_volume_rank) / 4.0 <= 3 THEN '🏆 Top Performer'
        WHEN (price_rank + rating_rank + sentiment_rank + review_volume_rank) / 4.0 <= 6 THEN '⭐ Strong Category'
        WHEN (price_rank + rating_rank + sentiment_rank + review_volume_rank) / 4.0 <= 9 THEN '📈 Growing Category'
        ELSE '⚠️ Needs Improvement'
    END as performance_tier
FROM ranked_metrics
ORDER BY composite_score ASC;
