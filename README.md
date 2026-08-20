# Atliq Hardware — Business Insights Using SQL

Answering real business questions for a global hardware company using SQL — from product-level sales reports to reusable stored procedures and market classification logic.

---

## About AtliQ Hardware

AtliQ Hardware is a global computer hardware company that sells PCs, mice, printers, and peripherals through three channels — **Retailers** (Croma, Best Buy, Amazon), **Direct** (AtliQ E-store, AtliQ Exclusive), and **Distributors** (regional wholesalers). They operate across APAC, EU, NA, and LATAM markets via both Brick & Mortar and E-Commerce platforms.

As their data scaled to millions of records, Excel-based analysis was no longer sustainable. This project uses SQL on a centralized relational database to answer business questions faster, reproducibly, and at scale.

---

## Key Insights (FY2021 — Croma India)

- ₹2.32 Cr total gross revenue across 710K+ units sold in 9 active months
- Dec 2020 was the peak month at ₹40.8L — nearly 1.8× the typical monthly run rate
- 3 fiscal months (Nov, Mar, Jul) have zero transactions in the source data — a data-quality observation, not a query error
- Unit pricing is fixed per product for the entire fiscal year, so revenue variation is driven entirely by quantity
- India qualifies as a "Gold" market (>5M units sold in FY2021)

---

## Business Questions Answered

| # | Business Question | Key SQL Concepts |
|---|---|---|
| Q01 | Generate a product-level monthly sales report for Croma India (FY2021) for downstream Excel analysis | Multi-table JOIN, subquery, custom function, ROUND() |
| Q02 | What are the total monthly gross sales for Croma across FY2021? | SUM(), GROUP BY, JOIN on composite key |
| Q02.1 | Automate Q02 so the same report works for any customer without rewriting the query | Stored Procedure, IN parameter, FIND_IN_SET() |
| Q03 | Classify any market as Gold (>5M units) or Silver for a given fiscal year | Stored Procedure, IN/OUT parameters, IF/ELSE, DECLARE, SELECT...INTO |

---

## Database Schema

The project uses a star schema with the following tables:

**Dimension tables:** dim_product (product_code, product, variant, division, segment, category), dim_customer (customer_code, customer, market)

**Fact tables:** fact_sales_monthly (date, product_code, customer_code, sold_quantity, fiscal_year), fact_gross_price (product_code, fiscal_year, gross_price)

**Custom function:** `GET_FISCAL_YEAR(date)` — AtliQ's fiscal year starts in September, so Sept 2020 maps to FY2021.

---

## Skills Demonstrated

- Multi-table JOINs across a star schema (dimension + fact tables)
- Subqueries for dynamic filtering
- Aggregation with GROUP BY for monthly rollups
- Stored Procedures with IN parameters for reusable reporting
- Stored Procedures with IN/OUT parameters and IF/ELSE conditional logic
- Data quality documentation (missing months, fixed pricing patterns)

---

## Tech Stack

- MySQL 8.0
- MySQL Workbench
- GitHub Pages (portfolio)

---

## Repository Structure

```
atliq-hardware-sql/
├── README.md
├── queries/
│   ├── q01_monthly_product_sales.sql
│   ├── q02_monthly_gross_sales.sql
│   ├── q02_1_stored_procedure.sql
│   └── q03_market_badge.sql
└── outputs/
    ├── q01_monthly_product_sales.png
    ├── q02_monthly_gross_sales.png
    ├── q02_1_stored_procedure.png
    └── q03_market_badge.png
```

---

## Author

**Vibha Mukati**
- Portfolio: [vibhamukati.github.io](https://vibhamukati.github.io)
- GitHub: [github.com/vibhamukati](https://github.com/vibhamukati)
