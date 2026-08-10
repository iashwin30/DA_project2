# 📊 Amazon E-commerce Product Analysis

## 📌 Project Overview

This project presents an end-to-end Exploratory Data Analysis (EDA) of Amazon e-commerce product data to uncover valuable business insights into pricing, discounts, customer ratings, reviews, and sentiment.

The dataset was sourced from **Kaggle** and analyzed using **Microsoft Excel, Python, SQL, and Tableau** to demonstrate a complete data analytics workflow. The project showcases practical data cleaning, exploratory analysis, sentiment analysis, and visualization techniques commonly used by Data Analysts.

---

## 🎯 Objectives

- Understand the structure and quality of the dataset
- Clean and preprocess product data
- Analyze pricing and discount trends
- Explore customer ratings and review patterns
- Perform sentiment analysis on customer reviews
- Generate actionable business insights
- Build an interactive Tableau dashboard

---

## 📂 Dataset

- **Source:** Kaggle
- **Dataset:** Amazon Sales Dataset
- **Original Dataset & Notebook:** https://www.kaggle.com/code/mehakiftikhar/amazon-sales-dataset-eda/input
- **File Format:** Excel (.xlsx) & CSV
- **Records:** 1,465
- **Features:** 21 columns including Product Name, Category, Actual Price, Discounted Price, Discount Percentage, Rating, Rating Count, Review Title, Review Content, User ID, and Product Link.

> **Note:** The dataset is publicly available on Kaggle and is used strictly for educational and portfolio purposes.

---

## 🛠️ Tools & Technologies

- Microsoft Excel (Data Formatting & Initial Cleaning)
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- TextBlob
- Jupyter Notebook
- SQL
- Tableau
- Git & GitHub

---

## 💡 Skills Demonstrated

- Data Cleaning & Preprocessing
- Exploratory Data Analysis (EDA)
- Data Visualization
- Statistical Analysis
- Customer Sentiment Analysis
- SQL Querying
- Dashboard Development
- Sentimental Analysis
- Business Insight Generation
- Version Control using Git & GitHub

---

## 📂 Project Structure

```text
Amazon_Ecommerce_Product_Analysis/
│
├── data/
│   ├── amazon.xlsx
│   └── amazon_sentiment_analysis.csv
│
├── notebooks/
│   └── Amazon_Ecommerce_Sentiment_Analysis.ipynb
│
├── images/
│
├── output/
│
├── sql/
│
├── tableau/
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

## 📈 Project Workflow

1. Data Collection
2. Data Formatting using Microsoft Excel
3. Data Understanding
4. Data Quality Assessment
5. Data Cleaning & Preprocessing using Python
6. Exploratory Data Analysis (EDA)
7. Pricing & Discount Analysis
8. Product Rating Analysis
9. Customer Sentiment Analysis using TextBlob
10. Business Insights & Recommendations
11. SQL Analysis
12. Tableau Dashboard Development

---

## 📊 Key Business Questions

- Which product categories have the highest number of products?
- Which categories offer the highest discounts?
- How are product prices distributed?
- Is there a relationship between discounts and ratings?
- Which products receive the highest number of customer reviews?
- What is the overall customer sentiment?
- Which categories demonstrate the highest customer satisfaction?

---

# 📈 SQL Analysis & Key Findings

## Business Question 1: Price Elasticity Analysis

**Objective**
Analyze the relationship between discount percentages, customer engagement, and customer satisfaction across product categories.

**SQL File**

sql/[01_Price_Elasticity_Analysis.sql](sql/01_Price_Elasticity_Analysis.sql)


**Query Output**

![01_Price_Elasticity_Analysis.png](images/sql_outputs/01_Price_Elasticity_Analysis.png)



**Key Findings**
- Discount effectiveness varies across product categories.
- Higher discounts do not consistently result in higher customer ratings.
- Categories respond differently to discount strategies, highlighting the need for category-specific pricing decisions.

**Business Insights**

- Customer response to discounts varies significantly across product categories, indicating that a single pricing strategy is unlikely to maximize sales across all products.
- Higher discounts do not consistently lead to better customer ratings or engagement, suggesting that factors such as product quality, brand reputation, and customer experience play a larger role in purchasing decisions.
- Categories with stronger discount elasticity present opportunities for targeted promotional campaigns to increase customer engagement and sales.
- Businesses should adopt data-driven pricing strategies by evaluating category-specific customer behavior instead of relying solely on aggressive discounting.
- Optimizing discounts based on customer response can improve profitability while maintaining customer satisfaction.

---

## Business Question 2: Optimal Discount Range

**Objective**
Identify the discount range that delivers the highest customer satisfaction and engagement within each product category.

**SQL File**

sql/[02_Optimal_Discount_Range.sql](sql/02_Optimal_Discount_Range.sql)


**Query Output**

![02_Optimal_Discount_Range.png](images/sql_outputs/02_Optimal_Discount_Range.png)

**Key Findings**
- The optimal discount range differs across product categories.
- Computers & Accessories perform best with 41–60% discounts.
- Office Products achieve the highest customer satisfaction with 1–20% discounts.
- Businesses should adopt category-specific discount strategies rather than applying a uniform discount policy.

**Business Insights**

- The optimal discount percentage differs across product categories, demonstrating that pricing strategies should be customized rather than standardized.
- Moderate discounts often achieve the best balance between customer satisfaction and profitability, reducing the need for excessive price reductions.
- Category-specific discount optimization enables businesses to maximize sales while protecting profit margins.
- Applying targeted promotional strategies based on historical customer behavior can improve conversion rates and customer retention.
- Data-driven discount planning helps businesses allocate promotional budgets more efficiently and improve overall pricing effectiveness.

---
## Business Question 3 : High Profit Potential Products

**Objective**

Identify premium-priced products with positive customer sentiment to highlight high-value products that are well-received by customers.


**SQL File**

sql/[03_High_Profit_Potential_Products.sql](sql/03_High_Profit_Potential_Products.sql)

**Query Output**

![03_High_Profit_Potential_Products.png](images/sql_outputs/03_High_Profit_Potential_Products.png)


**Key Findings**

- 9 of the Top 10 products belong to the Electronics category.
- Smart TVs account for the majority of premium products, with one premium smartphone also appearing in the Top 10.
- Only one product belongs to the Home & Kitchen category.
- Product ratings range from 4.1 to 4.7, indicating consistently high customer satisfaction.
- Most products have thousands of customer reviews, demonstrating strong customer engagement and credibility.
- Premium products continue to receive positive customer sentiment, even at prices ranging from ₹65,000 to ₹139,900.

**Business Insights**

- Electronics, particularly Smart TVs, dominate the premium product segment with strong customer satisfaction and engagement.
- Premium pricing does not negatively impact customer perception when products consistently deliver quality.
- High review volumes combined with strong ratings indicate established customer trust and market acceptance.
- Strategic discounts on premium products appear to encourage purchases while maintaining positive customer sentiment.
- The Home & Kitchen category has limited representation among premium products, indicating potential opportunities to expand premium offerings or strengthen marketing strategies.


---
## Business Question 4: Negative Sentiment By Category

**Objective**


Identify product categories with the highest proportion of negative customer reviews and understand the factors contributing to customer dissatisfaction.

**SQL File**

sql/[04_Negative_Sentiment_By_Category.sql](sql/04_Negative_Sentiment_By_Category.sql)


**Query Output**

![04_Negative_Sentiment_By_Category.png](images/sql_outputs/04_Negative_Sentiment_By_Category.png)

**Key Findings**
- Product categories were ranked based on the percentage of negative customer reviews, making it easy to identify categories with the highest levels of customer dissatisfaction.
- Along with sentiment distribution, the analysis compared average ratings, average discount percentages, and the number of products and reviews within each category.
- Categories with a higher proportion of negative reviews generally had lower average customer ratings, indicating a strong relationship between sentiment and product satisfaction.
- The analysis also showed that offering larger discounts did not necessarily reduce negative sentiment, suggesting that product quality and customer experience have a greater influence on customer opinions than pricing alone.
- Categories with a large number of reviews provide more reliable indicators of customer sentiment and should be prioritized when investigating recurring issues.

**Business Insights**

- Prioritize quality improvements in categories with the highest percentage of negative reviews to improve customer satisfaction and reduce negative feedback.
- Analyze customer review text for these categories to identify common complaints, such as product quality, durability, packaging, delivery delays, or misleading product descriptions.
- Do not rely solely on discounts to improve customer perception. While discounts can increase sales, they cannot compensate for poor product quality or customer experience.
- Strengthen quality assurance and supplier evaluation for products within high-negative-sentiment categories to minimize recurring issues.
- Monitor customer sentiment regularly after implementing improvements to evaluate whether corrective actions lead to higher ratings and more positive customer feedback.
- Use sentiment analysis alongside ratings and pricing metrics to support data-driven product improvement strategies and enhance the overall customer experience.
---
## Business Question 5: Negative Sentiment By Category

**Objective**

Analyze the relationship between discount percentages and customer sentiment to determine whether heavily discounted products are more likely to receive negative reviews.

**SQL File**

[05_Discount_vs_Sentiment_Analysis.sql](sql/05_Discount_vs_Sentiment_Analysis.sql)

**Query Output**

![05_Discount_Vs_Sentiment_Analysis.png](images/sql_outputs/05_Discount_Vs_Sentiment_Analysis.png)

**Key Findings**

- Positive sentiment accounted for the majority of customer reviews (1,435 reviews) with an average discount of 47.98%, indicating that heavily discounted products can still achieve high customer satisfaction when product quality meets expectations.
- Negative sentiment represented only 29 reviews, with an average discount of 43.90%, suggesting that higher discounts alone are not a primary driver of negative customer sentiment.
- Products with positive sentiment achieved a higher average rating (4.10) than negatively reviewed products (3.89), demonstrating a clear relationship between customer satisfaction and product ratings.
- The average selling price of positively reviewed products (₹5,474.83) was higher than that of negatively reviewed products (₹4,217.55), indicating that customers are willing to pay more for products that deliver a better overall experience.
- The limited number of negative reviews compared to positive reviews suggests that the overall product portfolio maintains a strong level of customer satisfaction.

**Business Insights**

- The analysis indicates that higher discounts do not necessarily lead to negative customer sentiment. Customer satisfaction appears to depend more on product quality, performance, and value than on discount levels alone.
- Products combining competitive discounts with positive customer sentiment present opportunities for sustained promotional campaigns, as they successfully balance customer value and satisfaction.
- Rather than increasing discounts further, businesses should focus on maintaining product quality, accurate product descriptions, and reliable customer service to preserve positive customer experiences.
- Although negative reviews are relatively few, they should be analyzed individually to identify recurring issues such as product defects, unmet expectations, or delivery-related problems.
- Businesses should combine pricing strategies with sentiment analysis to optimize promotional decisions, ensuring discounts support customer satisfaction without reducing perceived product value.

---
## Business Question 6: Subcategories correlation between rating and positive sentiment

**Objective**

To evaluate whether customer star ratings accurately reflect the sentiment expressed in written reviews across different product subcategories. This analysis compares ratings with review sentiment to validate the reliability of ratings as a measure of customer satisfaction and identify any inconsistencies.

**SQL File**

[06_Rating_vs_Sentiment_Validation.sql](sql/06_Rating_vs_Sentiment_Validation.sql)

**Query Output**

![06_Rating_vs_Sentiment_Validation.png](images/sql_outputs/06_Rating_vs_Sentiment_Validation.png)

**Key Findings**

- Most product subcategories demonstrated a very high level of positive customer sentiment, with positive sentiment percentages ranging from 92% to 100% across the analyzed categories.
- All analyzed subcategories were classified as "Highly Validated" or "Well Validated", indicating that customer ratings generally align with the sentiment expressed in review text.
- Kitchen & Home Appliances recorded one of the highest positive sentiment scores (98.7%) with an average rating of 4.05, suggesting consistently positive customer experiences.
- Accessories & Peripherals (Computers & Accessories) achieved a 98.4% positive sentiment with an average rating of 4.15, demonstrating excellent consistency between ratings and customer opinions.
- Several subcategories including Headphones, Home Audio, Mobile Accessories, Cameras & Photography, Components, Networking Devices, Printers, and Accessories showed 100% positive sentiment, indicating overwhelmingly positive customer feedback.
- Office Paper Products produced the strongest measurable rating–sentiment correlation (0.369), suggesting that higher ratings closely matched positive review sentiment within this subcategory.
- Some subcategories exhibited relatively low or slightly negative correlation values despite maintaining high positive sentiment. This occurs because nearly all reviews are positive, resulting in very little variation in sentiment values available for correlation analysis.
- Multiple subcategories returned NaN (Not a Number) for the correlation coefficient. This is expected because all reviews in those groups were classified as positive (100% positive sentiment), leaving no variation in the sentiment variable required for Pearson correlation calculation.
- Rating standard deviation remained relatively low across all subcategories (approximately 0.10–0.36), indicating that customer ratings are generally consistent with minimal disagreement among reviewers.


**Business Insights**

- The analysis confirms that star ratings are generally reliable indicators of customer satisfaction for the Amazon product categories included in this dataset.
- The consistently high positive sentiment across most subcategories suggests that the product portfolio is well received by customers, reflecting strong product quality and overall customer experience.
- Subcategories with 100% positive sentiment represent products that can be highlighted in marketing campaigns, recommendation systems, and promotional activities to strengthen customer trust and drive sales.
- Low rating variability indicates that customer opinions are stable, reducing uncertainty when evaluating product performance based solely on ratings.
- The relatively low or negative correlation values observed in a few highly rated subcategories should not be interpreted as poor customer satisfaction. Instead, they are primarily a statistical limitation caused by the lack of sentiment variation when almost every review is positive.
- Monitoring both review text sentiment and star ratings together provides a more comprehensive measure of customer satisfaction than relying on ratings alone, helping businesses identify hidden issues that numerical ratings may not reveal.
- Future analyses should prioritize subcategories with a broader mix of positive, neutral, and negative reviews, as correlation metrics become more meaningful when sentiment values exhibit greater variation.

--- 
## Business Question 7: Which Categories have high ratings but surprisingly low reviews counts?

**Objective**

Identify categories containing highly rated products with relatively few reviews, highlighting quality products that may have low customer awareness.

**SQL File**

[07_Hidden_Gems.sql](sql/07_Hidden_Gems.sql)

**Query Output**

![07_Hidden_Gems.png](images/sql_outputs/07_Hidden_Gems.png)


**Key Findings**

- Computers & Accessories emerges as a strong hidden-gem category, with the highlighted product achieving a 5.0 rating from only 23 reviews.
- The product has 7,732 reviews as the category median, meaning its 23 reviews are extremely low compared with typical products in the category.
- The product also has positive sentiment, supporting the indication of strong customer satisfaction.
- A 50% discount is currently associated with the highlighted product, creating an additional opportunity to increase visibility and sales.
- The result is classified as a 🌟 Premium Hidden Gem because it combines a 5.0 rating with a review count far below its category median.

**Business Insights**

The Computers & Accessories category contains quality products that appear to be significantly underexposed despite excellent customer satisfaction.

- **Increase visibility:** Promote highly rated, low-review products through recommendations, search placement, and targeted campaigns.
- **Leverage social proof:** Products with a 5.0 rating can be promoted as quality picks, while encouraging more genuine customer reviews can strengthen their credibility.
- **Use discounts strategically:** The 50% discount provides an opportunity to attract new customers and increase product awareness.
- **Identify similar products:** The same category-level median approach can be used to discover other hidden gems that may deserve additional marketing attention.

___

---
## Business Question 8: What is the average review length by sentiment, and does it correlate with rating?

**Objective**

Determine whether customers with different sentiment levels write reviews of different lengths, and whether review length is related to product rating.

**SQL File**

[08_Review_Length_Sentiment.sql](sql/08_Review_Length_Sentiment.sql)

**Query Output**

![08_Review_Length_Sentiment.png](images/sql_outputs/08_Review_Length_Sentiment.png)

**Key Findings**

- Positive reviews dominate the dataset, with 1,435 reviews (97.9%), compared with only 29 negative and 1 neutral review.
- Positive reviews have the highest average review length at 1,419, more than twice the negative-review average of 698.
- Positive reviews have an average rating of 4.10, while negative reviews average 3.89.
- The correlation between review length and rating for positive reviews is 0.0719, indicating a very weak positive relationship.
- Negative reviews show a correlation of 0.0904, also indicating a very weak relationship.


**Business Insights**

**What customers value:**
- Satisfied customers write 2x longer reviews → 
  *Action: Extract key themes from long positive reviews for marketing copy*

**What to monitor:**
- Very weak correlation (0.072) between review length and rating → 
  *Action: Don't rely on review length alone; use sentiment + rating together*

**Data quality note:**
- Negative reviews significantly underrepresented (29 vs 1,435) → 
  *Consider: Collecting more negative feedback for balanced analysis*
___

## Business Question 9: Bottom 10 products (low rating + negative sentiment) - quick-fix or discontinue?

**Objective**

Identify the 10 lowest-rated products with negative sentiment to determine which products require quick improvements or potential discontinuation.

**SQL File**

[09_Bottom_10_Products.sql](sql/09_Bottom_10_Products.sql)

**Query Output**

![09_Bottom_10_Products.png](images/sql_outputs/09_Bottom_10_Products.png)

**Key Findings**

- All 10 products have 100% negative sentiment in the analyzed reviews.
- Ratings range from 3.2 to 3.8, indicating moderate-to-low customer satisfaction.
- The top 4 products are classified as 🟡 Monitor & Improve, with ratings between 3.2–3.3.
- The remaining 6 products are classified as Low Risk, despite having 100% negative sentiment.
- Each product has only 1 negative review and 0 positive reviews in the analyzed sentiment data, so the sentiment sample is very limited.

**Business Insights**

- Focus on product improvement rather than immediate discontinuation, especially for the lowest-rated products.
- The 3.2–3.3 rated products should receive priority for quality checks and customer feedback analysis.
- Products with high rating_count but negative sentiment should be investigated carefully, as they may have a larger customer base but unresolved issues.
- Since the sentiment sample is small, more customer reviews should be collected before making a discontinue decision.
- The results suggest a need to investigate product quality, usability, and customer complaints before deciding whether to fix or discontinue a product.

---

## Business Question 10: Category Performance Scorecard: Which categories win on price, ratings, and sentiment?

**Objective**

- Evaluate category performance across price, ratings, positive sentiment, and review volume.
- Rank categories based on their performance across each individual metric.
- Identify top-performing categories using a combined composite score.
- Classify categories into performance tiers to simplify business interpretation.
- Identify improvement opportunities by comparing pricing, customer satisfaction, and engagement.


**SQL File**

[10_Category_Performance_Scorecard.sql](sql/10_Category_Performance_Scorecard.sql)

**Query Output**

![10_Category_Performance_Scorecard.png](images/sql_outputs/10_Category_Performance_Scorecard.png)

**Key Findings**

- Toys & Games ranked #1 overall with a composite score of 2.0, supported by the lowest average price (₹150), 4.3 rating, and 100% positive sentiment.
- Musical Instruments and Home Improvement were the next strongest categories, both achieving a 3.5 composite score with 100% positive sentiment.
- Electronics has the largest product portfolio with 490 products and the second-highest review volume (29,998), indicating strong market activity.
- Office Products achieved the highest average rating (4.31) and ranked #2 on price, but its 93.5% positive sentiment limited its overall performance.
- Home & Kitchen ranked lowest overall with a 6.8 composite score, despite maintaining a strong 97.5% positive sentiment.

**Business Insights**

- Prioritize value-driven categories such as Toys & Games and Home Improvement, where competitive pricing is combined with strong customer satisfaction.
- Optimize Electronics pricing, as its high average price of ₹10,128 reduces its overall performance despite strong product presence and customer engagement.
- Use Computers & Accessories as a benchmark, as it demonstrates a balanced combination of product scale, ratings, sentiment, and review volume.
- Improve Home & Kitchen performance through pricing optimization and product-quality improvements while maintaining its strong positive customer sentiment.
- Investigate low-rated categories and products, particularly Car & Motorbike, which has the lowest average rating (3.8) despite showing 100% positive sentiment.


**Note**

- Categories with very few products may produce less representative rankings and should be interpreted cautiously.
___


## 🚀Future Enhancements

- Complete SQL-based business analysis
- Develop an interactive Tableau dashboard
- Add advanced sentiment analysis techniques
- Publish project findings with dashboard screenshots
- Deploy an interactive analytics dashboard

 


## 👨‍💻 Author

**Raghunath E**

Aspiring Data Analyst | Python | SQL | Excel | Tableau | Power BI