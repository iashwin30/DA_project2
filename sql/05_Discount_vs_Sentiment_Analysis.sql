-- ==========================================================
-- Business Question 5:
-- Are highly discounted products more likely to have negative sentiment?
--
-- Objective:
-- Analyze the relationship between discount percentages and
-- customer sentiment to determine whether heavily discounted
-- products are more likely to receive negative reviews.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

--creating a sentiment discount analysis using a cte
WITH sentiment_discount_analysis AS (
    SELECT
        sentiment,
        COUNT(*) as review_count,
        ROUND(AVG(discount_percentage) * 100, 2) as avg_discount_pct,
        ROUND(MIN(discount_percentage) * 100, 2) as min_discount_pct,
        ROUND(MAX(discount_percentage) * 100, 2) as max_discount_pct,
        ROUND(AVG(rating), 2) as avg_rating,
        ROUND(AVG(actual_price), 2) as avg_price
    FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
    WHERE sentiment IS NOT NULL AND discount_percentage IS NOT NULL
    GROUP BY sentiment
)
SELECT
    sentiment,
    review_count,
    avg_discount_pct,
    ROUND(min_discount_pct, 1) as min_discount_pct,
    ROUND(max_discount_pct, 1) as max_discount_pct,
    avg_rating,
    ROUND(avg_price, 2) as avg_price,
    CASE --creating a condition based on the avg dis pct
        WHEN sentiment = 'Positive' AND avg_discount_pct < 35 THEN 'Sweet Spot: Moderate Discount'
        WHEN sentiment = 'Negative' AND avg_discount_pct > 40 THEN 'Warning: High Discount Attracts Negative Reviews'
        ELSE 'Neutral Pattern'
    END as insight
FROM sentiment_discount_analysis
ORDER BY avg_discount_pct DESC;