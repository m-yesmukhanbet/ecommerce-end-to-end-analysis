# E-commerce Business Performance Analysis (Olist)

Revenue, product, geography and delivery analysis of the Brazilian Olist marketplace: **98,666 orders and R$15.8M in payments**, transformed in PostgreSQL, validated in Python, presented in a Tableau dashboard.

![E-commerce Business Performance Dashboard](images/dashboard_screenshot.png)

## Business questions

1. Where does revenue come from: which months, categories and states?
2. How reliable is delivery, and where does it fail?
3. Which regions drive the seller side of the marketplace?

## Data

Brazilian E-Commerce Public Dataset by Olist (Kaggle), covering orders from 2016 to 2018. Raw tables used:

- `olist_orders_dataset`
- `olist_order_items_dataset`
- `olist_order_payments_dataset`
- `olist_customers_dataset`
- `olist_products_dataset`
- `olist_sellers_dataset`
- `product_category_name_translation`

## Key results

| Metric | Value |
|---|---|
| Total revenue (payments, incl. freight) | R$ 15,843,534 |
| Total orders | 98,666 |
| Average order value | R$ 160.58 |
| Product revenue / freight revenue | R$ 13.59M / R$ 2.25M |
| Best month | November 2017 (over R$ 1.17M) |
| Top category | health_beauty |
| Top customer state / top seller state | SP / SP |
| Highest late-delivery state | AL |

## Findings

- Revenue concentrates in São Paulo on both sides of the marketplace. SP leads customer revenue and seller revenue, so the platform depends on one state for demand and supply at the same time.
- health_beauty leads category revenue, followed by watches_gifts, bed_bath_table, sports_leisure and computers_accessories.
- November 2017 was the strongest month at over R$1.17M in revenue.
- Late-delivery rates vary by state, with Alagoas (AL) performing worst. Logistics in the Northeast deserve a closer look before any expansion there.

## Method

```
raw Olist tables ──> PostgreSQL: quality checks + 5 business summary tables ──> CSV
CSV ──> Python (pandas, matplotlib): validation, KPIs, charts ──> Tableau: dashboard
```

SQL builds five summary tables from the raw data: `monthly_revenue`, `category_revenue`, `state_revenue`, `delivery_performance`, `seller_performance` (`sql/02_export_business_tables.sql`, with quality checks in `01_data_quality_check.sql`). The notebook re-checks the exported tables, computes the KPIs above and produces the matplotlib charts. Tableau presents the final dashboard (`tableau/ecommerce_business_dashboard.twbx`).

Tools: PostgreSQL, DBeaver, Python (pandas, matplotlib), Tableau Public.

## Limitations

- Revenue means payment value and includes freight charges.
- The dataset ends in 2018, so the analysis describes marketplace structure, not current performance.
- Olist publishes no marketing or cost data, so the analysis stops at revenue and says nothing about profitability.

## Repository structure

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
├── notebooks/
│   └── ecommerce_end_to_end_analysis.ipynb
├── sql/
│   ├── 01_data_quality_check.sql
│   └── 02_export_business_tables.sql
└── tableau/
    └── ecommerce_business_dashboard.twbx
```

---

**Author:** Mukhammed Yesmukhanbet — MSc Management, Finance and Data Analytics (LUMSA, Rome)
[LinkedIn](https://www.linkedin.com/in/myesmukhanbet) · [GitHub](https://github.com/m-yesmukhanbet)
