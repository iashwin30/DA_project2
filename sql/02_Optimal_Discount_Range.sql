-- ==========================================================
-- Business Question 2
-- What is the optimal discount range for each category?
--
-- Objective:
-- Identify the discount range that delivers the highest customer
-- satisfaction and engagement within each product category.
--
--
-- Tools:
-- Google BigQuery
-- ==========================================================
WITH
  discount_bucket AS (
    SELECT
      product_id,
      category,
      CASE
        WHEN discount_percentage = 0.00 THEN "0% No Discount"
        WHEN discount_percentage BETWEEN 0.1 AND 0.20 THEN "1-20%"
        WHEN discount_percentage BETWEEN 0.21 AND 0.40 THEN "21-40%"
        WHEN discount_percentage BETWEEN 0.41 AND 0.60 THEN "41-60%"
        WHEN discount_percentage BETWEEN 0.61 AND 0.80 THEN "61-80%"
        WHEN discount_percentage BETWEEN 0.81 AND 0.90 THEN "81-90%"
        ELSE '91-94%'
        END
        AS discount_range,
      rating,
      rating_count,
      sentiment
    FROM
      `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
    WHERE discount_percentage IS NOT NULL AND rating IS NOT NULL
  )
SELECT
  category,
  discount_range,
  COUNT(DISTINCT (product_id)) AS total_products,
  ROUND(AVG(rating), 2) AS avg_rating,
  ROUND(AVG(rating_count), 2) AS avg_rating_count
FROM discount_bucket
GROUP BY category, discount_range
ORDER BY category, avg_rating DESC, avg_rating_count DESC;