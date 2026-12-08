#E-Commerce Cart Abandonment Analysis

An end-to-end data analytics project analyzing customer purchasing behaviour, cart abandonment patterns, funnel conversion, and marketing performance in an e-commerce business.

1. Project Overview

Cart abandonment is a common challenge for e-commerce businesses. Customers may browse products, add items to their carts, and begin checkout without completing their purchases.

This project analyzes 120,000 e-commerce sessions to understand customer purchasing behaviour, identify major funnel drop-offs, evaluate cart abandonment patterns, and examine performance across customer segments, devices, marketing channels, and campaign types.

The project uses Python for initial data inspection and preprocessing, PostgreSQL for SQL-based business analysis, and Power BI for interactive dashboard development.

2. Problem Statement

E-commerce businesses invest in attracting visitors and encouraging them to purchase products. However, not every visitor completes the purchasing journey.

Customers may leave at different stages, including product browsing, adding items to their carts, or starting checkout.

Main Business Question:

How can an e-commerce business identify customer drop-offs, understand cart abandonment patterns, evaluate marketing performance, and use data-driven insights to improve purchase conversion?

3. Project Objectives

- Measure overall website funnel performance.
- Identify the largest customer drop-off stage.
- Analyze monthly cart abandonment trends.
- Compare new and returning customer behaviour.
- Evaluate mobile and desktop performance.
- Analyze Metro and Non-Metro customer behaviour.
- Compare marketing channel and campaign performance.
- Estimate potential value associated with abandoned carts.
- Examine purchase and revenue patterns associated with discount usage.

4. Datasets

This project uses two CSV datasets.

Dataset 1: Original Dataset

File: "d2c_marketing_funnel_data.csv"

- Original D2C marketing funnel dataset.
- Contains 120,000 e-commerce session records.
- Includes customer activity, marketing channels, campaign types, devices, purchase information, and revenue.

Dataset 2: Analysis Dataset

File: "cart_abandonment_cleaned.csv"

- Prepared dataset used for the project analysis.
- Derived from the original dataset.
- Unnecessary columns were removed after initial data inspection.
- Used for subsequent SQL business analysis.

Dataset Overview

Attribute| Details
Total records| 120,000
Original columns| 17
Unique sessions| 120,000
Unique users| 112,352
Missing values| 0
Duplicate records| 0
Analysis period| July 1 – December 27, 2025

Important Dataset Columns

Column| Description
user_id| Customer identifier
session_id| Website session identifier
date / month| Session date and month
channel| Marketing acquisition channel
campaign_type| Marketing campaign category
device| Customer device
user_type| New or returning customer
region| Metro or Non-Metro classification
viewed_product| Product view indicator
added_to_cart| Cart addition indicator
checkout_started| Checkout initiation indicator
purchase_completed| Purchase completion indicator
discount_applied| Discount indicator
order_value| Recorded order/cart value
revenue| Recorded revenue

5. Tools and Technologies

Tool| Purpose
Python| Initial data inspection and preprocessing
Pandas| Dataset inspection and handling
PostgreSQL| Database management
SQL| Business analysis and funnel conversion
Power BI| Dashboard development and visualization
Jupyter Notebook| Python analysis environment
pgAdmin 4| SQL query execution


Dashboard Preview

"Cart Abandonment Dashboard" (./dashboard-screenshot.jpeg)

Dashboard Preview

"Cart Abandonment Dashboard" (dashboard-screenshot.jpeg)

6. Methodology

A. Python – Data Inspection and Preprocessing

Python was used for initial dataset inspection and basic preprocessing.

Activities performed:

- Checked dataset shape and dimensions.
- Examined column names and data types.
- Identified missing values.
- Checked duplicate records.
- Removed unnecessary columns.
- Prepared the dataset for further analysis.

B. PostgreSQL – SQL Business Analysis

SQL was the primary analytical component of this project.

A total of 10 business analyses were performed to answer important e-commerce business questions.

SQL Analyses Performed:

1. Overall Purchase Funnel Analysis
2. Monthly Cart Abandonment Trend
3. New vs Returning Customer Analysis
4. Mobile vs Desktop Analysis
5. Marketing Channel Performance
6. Campaign Type Performance
7. Metro vs Non-Metro Analysis
8. Potential Abandoned-Cart Value by Channel
9. Monthly Potential Abandoned-Cart Value
10. Discount Effectiveness Analysis

SQL Concepts Used:

- Aggregate functions
- GROUP BY and ORDER BY
- CASE statements
- Common Table Expressions (CTEs)
- Window functions (LAG and LEAD)
- FILTER clauses
- Date-based grouping
- Conditional calculations
- Conversion and abandonment rate calculations

C. Power BI – Dashboard Development

Developed an interactive Power BI dashboard to present important business metrics and customer behaviour patterns.
![E-Commerce Cart Abandonment Analysis Dashboard](dashboard-screenshot.jpeg)

The dashboard focuses on:

- Website sessions and revenue.
- Cart abandonment.
- Purchase conversion.
- Customer behaviour.
- Device performance.
- Marketing channel performance.
- Funnel conversion analysis.

7. Key Business Insights

Overall Purchase Funnel

- Overall website purchase conversion was 6.82%.
- The largest funnel drop-off occurred between product views and cart additions, at 65.13%.
- Checkout-to-purchase drop-off was also significant at 49.61%.

Cart Abandonment

- Overall cart abandonment remained approximately 69–71%.
- November recorded the highest monthly abandonment rate at 71.06%.
- Cart abandonment remained a persistent issue throughout the analysis period.

Customer Behaviour

- Returning customers had a slightly higher abandonment rate (70.48%) than new customers (69.55%).
- The difference was relatively small.

Device Analysis

- Mobile generated the highest website traffic and cart volume.
- Mobile abandonment was 70.06%, compared with 69.43% for desktop.
- Device-level abandonment differences were relatively small.

Marketing Channel Performance

- Paid Ads generated the highest purchase volume and recorded revenue.
- Email recorded the lowest abandonment rate at 68.85%.
- Email also had the highest cart-to-purchase conversion rate at 31.15%.

Campaign Performance

- Discount campaigns generated the highest purchase volume and revenue.
- Influencer campaigns recorded the highest abandonment rate at 70.25%.
- The available data does not establish whether discounts caused purchases or improved profitability.

Regional Analysis

- Non-Metro abandonment was slightly higher than Metro abandonment.
- The difference was relatively small.

Potential Abandoned-Cart Value

- Recorded potential abandoned-cart value totalled ₹94,68,525.
- Paid Ads accounted for the highest potential abandoned-cart value.

Important: Potential abandoned-cart value is not actual lost revenue or guaranteed recoverable revenue.

8. Dashboard

The Power BI dashboard provides a visual overview of e-commerce performance, customer behaviour, funnel conversion, and cart abandonment patterns.

"E-Commerce Cart Abandonment Analysis Dashboard" (dashboard-screenshot.png)

9. Results and Conclusion

The analysis identified significant drop-offs throughout the customer purchasing journey, particularly between product views and cart additions.

Cart abandonment remained consistently high across the observed period. Marketing channels showed different performance patterns, with Email demonstrating relatively stronger cart conversion and Paid Ads contributing the highest recorded revenue.

Customer and device-level differences were comparatively small.

The findings highlight opportunities to improve product discovery, review the checkout experience, investigate high-volume abandoned-cart channels, and evaluate marketing performance.

Overall, this project demonstrates how Python, SQL, and Power BI can be used together to transform raw e-commerce data into meaningful business insights and support data-driven decision-making.

10. Business Recommendations

Based on the analysis, the following actions are recommended:

- Improve product descriptions, images, and product-page experience.
- Make add-to-cart actions more visible.
- Review checkout complexity and payment experience.
- Investigate abandoned-cart volume from Paid Ads and Organic channels.
- Study Email campaign practices to understand its stronger cart conversion.
- Conduct mobile usability testing.
- Monitor customer and regional performance.
- Conduct controlled experiments to measure discount effectiveness.

These are proposed actions; their effectiveness needs to be measured after implementation.

11. Dataset Limitations

The available dataset has certain limitations:

- No product IDs, categories, or basket composition.
- No recorded reasons for cart abandonment.
- No payment failure information.
- No shipping charges or delivery-time information.
- No marketing campaign expenditure.
- No product costs or profit margins.
- Discount eligibility is unavailable for non-purchasing sessions.
- December data covers only December 1–27.

Analytical Considerations:

- Potential abandoned-cart value cannot be treated as actual lost revenue.
- Discount effectiveness cannot be established from the available data.
- Marketing ROI and ROAS cannot be calculated without campaign expenditure.
- Observed relationships do not establish causation.

12. Future Work

Potential areas for further analysis include:

- Product-level abandonment analysis.
- Checkout-step and payment-failure analysis.
- Cart recovery campaign measurement.
- Discount effectiveness through controlled experiments.
- Marketing ROI and ROAS analysis.
- Customer lifetime value analysis.
- Actual recovered revenue measurement.
- Delivery experience analysis by region.

13. How to Run This Project

Prerequisites

- Python
- Jupyter Notebook
- PostgreSQL
- pgAdmin 4
- Power BI Desktop

Step 1: Clone the Repository

git clone https://github.com/farhakounen/ecommerce-cart-abandonment-analysis.git

Step 2: Install Python Libraries

pip install pandas jupyter

Step 3: Run the Python Notebook

Open "card abandonment.ipynb" in Jupyter Notebook to inspect the dataset and review the initial preprocessing steps.

Step 4: Run SQL Analysis

1. Open PostgreSQL using pgAdmin 4.
2. Create a database.
3. Import the analysis CSV dataset.
4. Open the SQL analysis file.
5. Execute the queries to reproduce the business analysis.

Step 5: Open the Power BI Dashboard

Download or open the ".pbix" file using Power BI Desktop to explore the dashboard.
## Author and Contact
Farha Kounen
Aspiring Data Analyst

- GitHub: "farhakounen" (https://github.com/farhakounen)
- LinkedIn: linkedin:www.linkedin.com/in/farha-kounen-9a1711420

---

Project Domain: E-commerce Analytics

Core Skills: Python | PostgreSQL | SQL | Power BI | Business Analysis
