-- ==========================================================
-- Business Question 3:
-- Top 10 Products with Highest Profit Potential
--
-- Objective:
-- Identify premium-priced products with positive customer
-- sentiment to highlight high-value products that are
-- well-received by customers.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

SELECT
    product_id,
    product_name,
    category,
    ROUND(actual_price, 2) AS actual_price,
    ROUND(discount_percentage * 100, 1) AS discount_pct,
    ROUND(selling_price, 2) AS selling_price,
    rating,
    rating_count,
    sentiment,
    ROW_NUMBER() OVER (
        ORDER BY
            actual_price DESC,
            rating DESC,
            rating_count DESC
    ) AS price_rank
FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
WHERE
    sentiment = 'Positive'
    AND rating >= 4.0
    AND rating_count >= 100
    AND actual_price IS NOT NULL
ORDER BY
    actual_price DESC,
    rating DESC,
    rating_count DESC
LIMIT 10;