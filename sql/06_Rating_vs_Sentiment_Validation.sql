-- ==========================================================
-- Business Question 6:
-- Which subcategories show the strongest correlation between rating and positive sentiment?
--
-- Objective:
-- Validate whether star ratings accurately represent customer satisfaction.
-- Identify product subcategories where ratings closely match review sentiment.
-- Detect categories where ratings and review text disagree.
--
-- Tools:
-- Google BigQuery
-- ==========================================================

SELECT
    category,
    subcategory_1,
    COUNT(DISTINCT product_id) as products,
    COUNT(*) as total_reviews,
    ROUND(AVG(rating), 2) as avg_rating,
    ROUND(STDDEV(rating), 2) as rating_stddev,
    COUNTIF(sentiment = 'Positive') as positive_reviews,
    COUNTIF(sentiment = 'Negative') as negative_reviews,
    COUNTIF(sentiment = 'Neutral') as neutral_reviews,
    ROUND(100 * COUNTIF(sentiment = 'Positive') / COUNT(*), 1) as positive_sentiment_pct,
    ROUND(CORR(rating, CASE WHEN sentiment = 'Positive' THEN 1 ELSE 0 END), 3) as rating_sentiment_correlation,
    CASE
        WHEN ROUND(100 * COUNTIF(sentiment = 'Positive') / COUNT(*), 1) >= 85
            AND ROUND(AVG(rating), 2) >= 4.0 THEN 'Highly Validated'
        WHEN ROUND(100 * COUNTIF(sentiment = 'Positive') / COUNT(*), 1) >= 70
            AND ROUND(AVG(rating), 2) >= 3.5 THEN 'Well Validated'
        ELSE 'Needs Review'
    END as validation_status
FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`
WHERE category IS NOT NULL
    AND subcategory_1 IS NOT NULL
    AND rating IS NOT NULL
    AND sentiment IS NOT NULL
GROUP BY category, subcategory_1
HAVING COUNT(*) >= 5  -- At least 5 reviews per subcategory
ORDER BY rating_sentiment_correlation DESC;

