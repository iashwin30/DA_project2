-- ==========================================================
-- Business Question 9:
-- Bottom 10 products (low rating + negative sentiment) - quick-fix or discontinue?
--
-- Objective:
-- Identify the 10 lowest-rated products with negative sentiment to determine which products require quick improvements or potential discontinuation.
--
-- Tools:
-- Google BigQuery
-- ==========================================================


SELECT
    product_id,
    product_name,
    category,
    ROUND(actual_price, 2) AS price,
    rating,
    rating_count,
    COUNTIF(sentiment = 'Negative') AS negative_reviews,
    COUNTIF(sentiment = 'Positive') AS positive_reviews,

    ROUND(
        100 * COUNTIF(sentiment = 'Negative') / COUNT(*), 1
    ) AS negative_sentiment_pct,

    ROUND(AVG(review_length), 0) AS avg_review_length,

    ROUND(discount_percentage * 100, 1) AS discount_pct,

    CASE
        WHEN rating < 2.0
             AND 100 * COUNTIF(sentiment = 'Negative') / COUNT(*) > 70
            THEN '🔴 Immediate Action Required'

        WHEN rating < 3.0
             AND 100 * COUNTIF(sentiment = 'Negative') / COUNT(*) > 50
            THEN '🟠 High Priority Fix'

        WHEN rating < 3.5
             AND 100 * COUNTIF(sentiment = 'Negative') / COUNT(*) > 40
            THEN '🟡 Monitor & Improve'

        ELSE 'Low Risk'
    END AS action_required

FROM `portfolioprojects-503720.amazon_ecommerce_analysis.amazon_sentiment_analysis`

WHERE sentiment IS NOT NULL

GROUP BY
    product_id,
    product_name,
    category,
    actual_price,
    rating,
    rating_count,
    discount_percentage

HAVING
    rating < 4.0
    AND COUNTIF(sentiment = 'Negative') > 0

ORDER BY
    rating ASC,
    rating_count DESC

LIMIT 10;