# Olist E-Commerce Data Warehouse & Analytics (Snowflake)

An end-to-end ELT data warehouse built in **Snowflake** using the **Medallion Architecture** (Bronze → Silver → Gold) on 100,000+ real Brazilian e-commerce orders from the Olist dataset.

> *Migrated and scaled from my earlier foundational [MySQL Exploratory Analysis](https://github.com/shiva-00) into a production-style Star Schema warehouse in Snowflake.*

---

## Architecture

- **Bronze (`RAW`)**: Raw ingestion of 9 source CSV tables from Kaggle.
- **Silver (`STAGING`)**: Data profiling, deduplication, type casting, null handling, and Portuguese-to-English product category translation.
- **Gold (`ANALYTICS`)**: 5-table Star Schema designed for analytical querying:
  - **Fact Tables:** `FACT_ORDER_ITEMS`, `FACT_ORDER_PAYMENTS`
  - **Dimension Tables:** `DIM_CUSTOMERS`, `DIM_SELLERS`, `DIM_PRODUCTS`

---

## Repository Structure

| File | Layer | Description |
| :--- | :--- | :--- |
| `01_setup.sql` | Infrastructure | Virtual warehouse, database, and Bronze/Silver/Gold schemas |
| `02_data_ingestion.sql` | Bronze | Raw table definitions and data loading |
| `03_data_profiling.sql` | Silver | Row counts, null checks, and uniqueness profiling |
| `04_staging_transformations.sql` | Silver | Cleaning, standardization, and category translation |
| `05_analytics_star_schema.sql` | Gold | Star Schema (`FACT_` and `DIM_`) DDL and population |
| `06_business_insights.sql` | Gold | 7 advanced analytical queries answering core business questions |

---

## Business Insights & SQL Patterns

| # | Business Question | Key SQL Concepts |
| :-: | :--- | :--- |
| 1 | Top 10 Product Categories by Revenue & Late Delivery Rate | `LEFT JOIN`, `COALESCE`, `ZEROIFNULL`, `DATEDIFF` |
| 2 | Payment Behavior & Installment Trends by Customer State | `COUNT(DISTINCT)`, conditional `AVG(CASE WHEN)` |
| 3 | Seller Logistics & Fulfillment SLA Performance by State | `HAVING`, carrier handoff vs. total transit SLAs |
| 4 | Monthly Marketplace Growth & Seasonality Momentum | CTE chaining, `DATE_TRUNC`, `LAG()`, running `SUM() OVER()` |
| 5 | Top 3 Product Categories per Major State (≥$100K) | `DENSE_RANK() OVER (PARTITION BY)`, `QUALIFY`, revenue share % |
| 6 | Customer Retention & RFM Value Segmentation | Multi-CTE, `MEDIAN() OVER()`, `CASE WHEN` tiers |
| 7 | Order-Level Billing vs. Payment Reconciliation | Separate Fact CTEs to prevent Fact-to-Fact join fan-out |

---

## Key Findings (Delivered Orders)

- **Category Revenue vs. Delivery Risk:** `health_beauty` leads all categories (~$1.23M across 8,647 orders) and carries the highest late-delivery rate among the top 10 categories (**9.05%**).
- **Geographic Concentration:** São Paulo (`SP`) drives **~$5.77M** across **40,500 delivered orders**—nearly 3× the next largest state (`RJ` at ~$2.06M).
- **Seller Fulfillment Bottlenecks:** `SP` hosts 1,769 active sellers (~3.3-day average carrier handoff), while remote single-seller hubs like `MA` average **~5.0 days** handoff and **~17.7 days** total transit.
- **Credit & Installment Reliance:** Credit cards represent roughly **63%–79%** of payment records across states, averaging **3.2 to 4.7 installments**.

---

## How to Run

1. Download the dataset from Kaggle: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
2. Create a free Snowflake trial account and open Snowsight.
3. Run the SQL scripts sequentially from `01_setup.sql` through `06_business_insights.sql`.

---

## About Me

**Shiva** — Data Analyst based in Bengaluru, India  
- Portfolio: [shiva-00.github.io](https://shiva-00.github.io)  
- GitHub: [github.com/shiva-00](https://github.com/shiva-00)  
- Email: shivakumar1b2d@gmail.com