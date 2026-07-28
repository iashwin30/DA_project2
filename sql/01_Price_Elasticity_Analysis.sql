-- ==========================================================
-- Business Question:
-- Which categories have the highest price elasticity relative to discounts?
--
-- Objective:
-- Analyze the relationship between discount percentages,
-- customer engagement, and customer satisfaction across product categories.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

SELECT
  category,
  COUNT(DISTINCT product_id) AS total_products,
  ROUND(AVG(discount_percentage), 2) AS avg_discount_pct,
  ROUND(AVG(rating_count), 2) AS avg_reviews_count,
  ROUND(CORR(discount_percentage, rating_count), 3)
    AS discount_review_correlation,
  ROUND(CORR(discount_percentage, rating), 3) AS discount_rating_correlation,
  CASE
    WHEN CORR(discount_percentage, rating_count) > 0.3 THEN 'High Elasticity'
    WHEN CORR(discount_percentage, rating_count) BETWEEN -0.1 AND 0.3
      THEN 'Moderate Elasticity'
    ELSE 'Low Elasticity'
    END
    AS elasticity_level
FROM
  `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
WHERE
  discount_percentage IS NOT NULL
  AND rating_count IS NOT NULL
  AND category IS NOT NULL
GROUP BY category
HAVING COUNT(DISTINCT product_id) >= 30
ORDER BY discount_review_correlation DESC;