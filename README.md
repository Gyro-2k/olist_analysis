# Olist E-commerce Analysis Using SQL and Power BI

## Overview
This project analyzes the comprehensive dataset provided by Olist, a leading Brazilian e-commerce platform. By examining customer orders, product details, seller performance, reviews, and sales metrics, we extract valuable insights into customer behavior, product performance, and overall business trends. This analysis is aimed at supporting data-driven decision-making for enhanced business strategies.

---

## Objectives

### 1. Exploratory Data Analysis (EDA) using SQL
SQL queries are used to conduct in-depth Exploratory Data Analysis across three key segments:
- Customer and Seller Analysis
- Delivery and Review Analysis
- Sales and Revenue Analysis

### 2. Power BI Dashboard
An interactive Power BI Dashboard providing visual analysis of the Olist dataset, enabling data-driven decision-making across two report pages:
- **Overview** — High-level KPIs, payment trends, revenue vs prior year, and cumulative YTD performance
- **Order Analysis** — Geographic order distribution, monthly order trends, and product category breakdown

---

## Dataset
This dataset, provided by Olist, is available on [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) and consists of 9 CSV files.

The dataset contains **100K e-commerce orders from 2016 to 2018**, spanning multiple Brazilian marketplaces. It provides a comprehensive view of each order, covering order status, pricing, payments, freight details, customer demographics, product attributes, and customer reviews.

| File | Description |
|---|---|
| olist_orders_dataset.csv | Order lifecycle and status |
| olist_order_items_dataset.csv | products, sellers, price, freight |
| olist_customers_dataset.csv | Customer location data |
| olist_order_payments_dataset.csv | Payment type, installments, value |
| olist_order_reviews_dataset.csv | Review scores and comments |
| olist_products_dataset.csv | Product categories and dimensions |
| olist_sellers_dataset.csv | Seller location data |
| olist_geolocation_dataset.csv | Lat/Long coordinates by zip code |
| olist_product_category_name_translation.csv | Portuguese to English category names |

---

## Tools Used
- **SQL / PostgreSQL** — Data analysis and EDA using Joins, CTEs, Subqueries, Aggregate Functions
- **pgAdmin 4** — PostgreSQL database management and query execution
- **Power BI** — Interactive dashboard and data visualization
- **Git & GitHub** — Version control and project sharing

---

## Skills Demonstrated
- **SQL** — Joins, CTEs, Subqueries, GROUP BY, Aggregate Functions, Window Functions, INTERVAL arithmetic
- **PostgreSQL** — Database querying and EDA on relational data
- **ETL** - Extracted data, transformed it using SQL, and loaded results into Power BI for visualization
- **Power BI** — Multi-page interactive dashboards with slicers, KPI cards, maps, pie charts, combo charts, and gauge visuals
- **Business Intelligence** — Customer behavior analysis, sales trend analysis, delivery performance, and review sentiment

---

## Exploratory Data Analysis (EDA)

### 1. Customer and Seller Analysis

**Questions answered:**
1. What are the top 10 cities with the most customers?
2. Which states do the top 10 customer cities belong to?
3. What are the top 10 cities with the most sellers?
4. Which states do the top 10 seller cities belong to?
5. Is there a geographic relationship between customers and sellers?

![Most Customers by City](https://github.com/Gyro-2k/olist_analysis/blob/main/visuals/customers_by_city.jpg)

**Key Insights:**
- São Paulo city has the largest customer base with **15,540 customers**
- The state of São Paulo dominates with **41.7% of all customers**
- São Paulo also leads in sellers with **694 sellers** — nearly 60% of all sellers nationally
- There is a strong geographic correlation between customer and seller concentration — both are heavily concentrated in the Southeast region (SP, RJ, MG)

📄 [SQL File — Customer and Seller Analysis](https://github.com/Gyro-2k/olist_analysis/blob/main/eda/customers_and_sales_analysis.sql)

---

### 2. Delivery and Review Analysis

**Questions answered:**
1. What is the average time for payment approval after purchase?
2. What are the fastest and slowest delivery times?
3. What is the average difference between actual and estimated delivery?
4. What is the distribution of review scores?
5. What is the relationship between delivery time and review score?

![Ratings Distribution](https://github.com/Gyro-2k/olist_analysis/blob/main/visuals/ratings_distribution.jpg)

**Key Insights:**
- On average, payment is approved within **10 hours** of purchase
- Average delivery time is **12.5 days** from purchase to delivery
- The fastest delivery was **12 hours**; the slowest took **209 days**
- On average, orders arrive **10 days before** the estimated delivery date
- **57.78%** of all reviews are 5-star; **11.51%** are 1-star
- Orders delivered **early (>7 days before estimate)** average **4.32 stars**
- Orders delivered **late (>7 days after estimate)** average only **1.73 stars**
- Clear correlation: the longer the delivery, the lower the review score

📄 [SQL File — Delivery and Review Analysis](https://github.com/Gyro-2k/olist_analysis/blob/main/eda/delivery_and_review_analysis.sql)

---

### 3. Sales and Revenue Analysis

**Questions answered:**
1. What are the top 10 most expensive and cheapest product categories by average price?
2. What is the distribution of payment installments?
3. What are the total orders yearly and monthly?
4. What is the total sales revenue yearly and monthly?
5. What is the average freight paid by customers?

![Payments Distribution](https://github.com/Gyro-2k/olist_analysis/blob/main/visuals/payments_distribution.jpg)

**Key Insights:**
- **Computers** is the most expensive category with an average price of **R$ 1,098**
- **Home Comfort** is the cheapest at **R$ 25.34** average
- **Bed, Bath & Table** is the most ordered category at **14.60%** of all orders
- **73.92%** of payments are made by credit card; for orders over R$ 200, this rises to **80%**
- **50.6%** of payments are made in a single installment; 70% within 3 installments
- Revenue grew sharply from **R$ 0.05M in 2016** to **R$ 6.16M in 2017** and **R$ 7.39M in 2018**
- Average freight charge per order: **R$ 19.99**

📄 [SQL File — Sales and Revenue Analysis](https://github.com/Gyro-2k/olist_analysis/blob/main/eda/sales_and_revenue_analysis.sql)

---

## Power BI Dashboard

The Power BI Dashboard provides an interactive and visually compelling analysis of the Olist dataset across two pages.

### Page 1 — Overview
![Overview Dashboard](https://github.com/Gyro-2k/olist_analysis/blob/main/visuals/olist_dashboard_overview.jpg)

**Visuals included:**
- 5 KPI Cards — Revenue, Total Orders, Number of Customers, Number of Sellers, Average Review Score
- Payment Type pie chart
- Revenue vs Revenue PY gauge chart
- Review Score pie chart
- Sales YTD and Orders YTD dual-axis line chart
- Interactive slicers - Year, Order Status, Customer State

### Page 2 — Order Analysis
![Order Analysis Dashboard](https://github.com/Gyro-2k/olist_analysis/blob/main/visuals/olist_dashboard_order_analysis.jpg)

**Visuals included:**
- Orders by State map (bubble map of Brazil)
- Orders by Product horizontal bar chart
- Orders PY, Orders and Sales combo chart (line + stacked column)
- Interactive slicers — Year, Order Status, Customer State

---

## Key Insights

1. **São Paulo dominates both supply and demand** — SP accounts for 42% of customers and 60% of sellers, indicating both opportunity and over-concentration risk in other states.

2. **Delivery speed directly drives review scores** — Orders delivered within 2 weeks average 4.35 stars; after 5 weeks, this drops to 1.97 stars. Logistics optimization is the single biggest lever for customer satisfaction.

3. **Credit card is the dominant payment method** — 74% overall and 81% for high-value orders (>R$200), suggesting installment credit is a key purchase enabler for Brazilian customers.

4. **Revenue grew 12,000%+ from 2016 to 2017** — indicating rapid platform adoption, with continued steady growth into 2018.

5. **Bed, Bath & Table leads in order volume** but computers lead in average order value — pointing to different optimization strategies needed for volume vs. value categories.

6. **91.8% of orders are delivered before the estimated date** — a strong operational performance metric, though the 8.2% late deliveries disproportionately damage review scores.
