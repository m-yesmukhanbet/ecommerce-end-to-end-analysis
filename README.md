# E-commerce End-to-End Analysis

## Project Overview

This project presents an end-to-end e-commerce business analysis using SQL, Python, and Tableau.

The goal is to analyze marketplace performance, create business summary tables, validate the data in Python, and build a final Tableau dashboard for business decision-making.

The project follows a complete analytics workflow:

SQL was used to create business summary tables from raw e-commerce data.

Python was used to validate exported tables, calculate key business metrics, create visual analysis, and summarize insights.

Tableau was used to build a final dashboard for business storytelling and KPI reporting.

## Tools Used

- PostgreSQL
- DBeaver
- Python
- pandas
- matplotlib
- Tableau Public
- GitHub

## Dataset

The project uses the Brazilian E-Commerce Public Dataset by Olist.

The dataset contains information about orders, customers, products, sellers, payments, and delivery performance.

Main raw tables used:

- `olist_orders_dataset`
- `olist_order_items_dataset`
- `olist_order_payments_dataset`
- `olist_customers_dataset`
- `olist_products_dataset`
- `olist_sellers_dataset`
- `product_category_name_translation`

## Project Structure

```text
ecommerce-end-to-end-analysis/
├── README.md
├── data/
│   ├── raw/
│   └── processed/
│       ├── monthly_revenue.csv
│       ├── category_revenue.csv
│       ├── state_revenue.csv
│       ├── delivery_performance.csv
│       └── seller_performance.csv
├── images/
│   ├── dashboard_screenshot.png
│   ├── monthly_revenue_trend.png
│   ├── top_categories.png
│   ├── state_revenue.png
│   ├── delivery_performance.png
│   └── seller_state_revenue.png
├── notebooks/
│   └── ecommerce_end_to_end_analysis.ipynb
├── sql/
│   ├── 01_data_quality_check.sql
│   └── 02_export_business_tables.sql
└── tableau/
    └── ecommerce_business_dashboard.twbx
```

## SQL Analysis

SQL was used to transform raw e-commerce tables into clean business summary tables.

The main SQL outputs were:

- `monthly_revenue`
- `category_revenue`
- `state_revenue`
- `delivery_performance`
- `seller_performance`

These tables were exported as CSV files and used in Python and Tableau.

## Python Analysis

Python was used to load the processed CSV files and validate the outputs created in SQL.

Main Python analysis sections:

- Business KPI summary
- Monthly revenue trend
- Product category performance
- Revenue by customer state
- Delivery performance
- Seller performance
- Final business insights

## Dashboard Preview

![E-commerce Business Performance Dashboard](images/dashboard_screenshot.png)

## Key Business Metrics

- Total Revenue: **15,843,533.63**
- Total Orders: **98,666**
- Average Order Value: **160.58**
- Product Revenue: **13,591,572.86**
- Freight Revenue: **2,251,915.95**
- Best Revenue Month: **November 2017**
- Best Product Category: **health_beauty**
- Best Customer State: **SP**
- Top Seller State: **SP**
- Highest Late Delivery State: **AL**

## Dashboard Sections

The Tableau dashboard includes the following sections:

- Total revenue
- Total orders
- Average order value
- Monthly revenue trend
- Top product categories by revenue
- Revenue by customer state
- Late delivery percentage by state
- Revenue by seller state

## Key Insights

The marketplace generated more than **15.8 million** in total revenue.

The strongest revenue month was **November 2017**, with more than **1.17 million** in total revenue.

The top product category was **health_beauty**, followed by watches_gifts, bed_bath_table, sports_leisure, and computers_accessories.

The customer state with the highest revenue was **SP**, showing that São Paulo was the strongest customer market.

Seller revenue was also strongly concentrated in **SP**, meaning São Paulo was the main seller-side commercial center.

Delivery performance varied across states. The state with the highest late delivery percentage was **AL**, showing potential logistics challenges.

## Business Interpretation

The analysis shows that revenue is concentrated in specific product categories and geographic regions.

The company should continue focusing on high-performing categories such as health_beauty, watches_gifts, and bed_bath_table.

São Paulo is the most important market from both the customer and seller perspective, so it should remain a strategic priority.

States with high late delivery percentages should be investigated further to improve logistics performance and customer satisfaction.

## Skills Demonstrated

This project demonstrates the following data analyst skills:

- SQL data transformation
- PostgreSQL table creation
- Data quality checking
- CSV export workflow
- Python data validation
- pandas analysis
- Data visualization with matplotlib
- Tableau dashboard design
- KPI reporting
- Business storytelling
- End-to-end analytics workflow
- GitHub project documentation

## Final Conclusion

This project demonstrates a complete end-to-end data analytics workflow for e-commerce business performance analysis.

SQL was used to create clean business summary tables from raw marketplace data.

Python was used to validate the processed data, calculate KPIs, create visual analysis, and summarize business insights.

Tableau was used to build a final dashboard that presents revenue, product, geography, delivery, and seller performance in a business-friendly format.

Overall, this project shows how SQL, Python, and Tableau can work together to support data-driven decision-making in an e-commerce marketplace.