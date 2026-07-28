-- ==========================================================
-- Business Question 2
-- What is the optimal discount range for each category?
--
-- Objective:
-- Identify the discount range that delivers the highest customer
-- satisfaction and engagement within each product category.
-- Compare discount performance across categories to determine
-- the most effective discount strategy.
-- ==========================================================
--
--
-- Tools:
-- Google BigQuery
-- ==========================================================

-- Created Discount bucket with CTE,
WITH discount_bucket AS (
    SELECT
        product_id,
        category,
        CASE
        WHEN discount_percentage = 0.00 THEN '0% No Discount'
        WHEN discount_percentage BETWEEN 0.1 AND 0.20 THEN '1-20%'
        WHEN discount_percentage BETWEEN 0.21 AND 0.40 THEN '21-40%'
        WHEN discount_percentage BETWEEN 0.41 AND 0.60 THEN '41-60%'
        WHEN discount_percentage BETWEEN 0.61 AND 0.80 THEN '61-80%'
        WHEN discount_percentage BETWEEN 0.81 AND 0.90 THEN '81-90%'
        ELSE '91-94%'
        END
        AS discount_range,
        rating,
        rating_count,
        sentiment
    FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
    WHERE discount_percentage IS NOT NULL
        AND rating IS NOT NULL
),
--Calculate performance metrics for each discount range
 discount_summary AS (
    SELECT
        category,
        discount_range,
        COUNT(DISTINCT product_id) AS total_products,
        ROUND(AVG(rating), 2) AS avg_rating,
        ROUND(AVG(rating_count), 0) AS avg_review_count,
        COUNTIF(sentiment = 'Positive') AS positive_count,
        ROUND(100 * COUNTIF(sentiment = 'Positive') / COUNT(*), 1) AS positive_sentiment_pct,
        ROUND(100 * COUNTIF(sentiment = 'Negative') / COUNT(*), 1) AS negative_sentiment_pct
    FROM discount_bucket
    GROUP BY category, discount_range
    HAVING COUNT(DISTINCT product_id) >= 10
),
--Rank discount ranges within each category
ranked_discount AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY avg_rating DESC,
                     total_products DESC,
                     avg_review_count DESC
        ) AS discount_rank
    FROM discount_summary
)

SELECT
    category,
    discount_range,
    product_count,
    avg_rating,
    avg_review_count,
    positive_sentiment_pct,
    negative_sentiment_pct
FROM ranked_discount
WHERE discount_rank = 1
ORDER BY category;