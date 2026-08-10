-- ==========================================================
-- Business Question 8:
-- What is the average review length by sentiment, and does it correlate with rating?
--
-- Objective:
-- Determine whether customers with different sentiment levels write reviews of different lengths, and whether review length is related to product rating.
--
-- Tools:
-- Google BigQuery
-- ==========================================================


SELECT
  sentiment,
  COUNT(*) as review_count,
  ROUND(AVG(review_length), 0) as avg_review_length,
  ROUND(AVG(rating), 2) as avg_rating,
  CORR(review_length, rating) as correlation
FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
WHERE sentiment IS NOT NULL
  AND review_length > 0
  AND rating > 0
GROUP BY sentiment
ORDER BY avg_review_length DESC;