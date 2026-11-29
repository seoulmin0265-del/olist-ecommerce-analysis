# Olist E-commerce Customer & Delivery Analysis

> **Status:** Portfolio work in progress. Tableau dashboard is not yet finalized. Results and business recommendations require final validation.

## Project overview

An exploratory analysis of the public Olist Brazilian e-commerce dataset, focused on customer purchase behavior, RFM segmentation, delivery performance, and customer reviews. The goal is to explore which customer groups and delivery regions may deserve operational attention.

## Questions explored

1. How do customer groups differ in recency, frequency and monetary value (RFM)?
2. What product categories are preferred by each customer segment?
3. How do delivery time and delay rates vary by region, and how do they relate to review scores?
4. Which metrics could help prioritize delivery improvements?

## Tools

- Python / pandas: data loading, validation, exploratory analysis and exports
- SQL: MySQL exploratory queries; SQLite queries embedded in the notebook
- Tableau: visualization workbook (**in progress**)

## Repository structure

```text
notebooks/olist_eda_and_rfm.ipynb   # analysis notebook
sql/exploratory_analysis.sql        # exploratory MySQL queries (not final/refactored)
tableau/olist_dashboard_work_in_progress.twb  # unfinished Tableau workbook
```

## Data and how to run

Download the **Brazilian E-Commerce Public Dataset by Olist** from Kaggle and place the original CSV files in `data/raw/` at the repository root. The notebook references files such as `olist_orders_dataset.csv`, `olist_customers_dataset.csv`, `olist_order_items_dataset.csv`, and the other related Olist tables. The dataset is not redistributed in this repository.

Open `notebooks/olist_eda_and_rfm.ipynb` from the repository root or `notebooks/` directory. Install the packages imported in the notebook (including pandas, matplotlib, seaborn) before execution. The notebook has **not yet been verified to run end-to-end** with a fresh download.

## Analysis workflow

- Validate table row counts and order-level KPIs
- Explore orders, payment methods, sales, reviews and delivery metrics
- Build RFM scores and customer segments
- Compare segment-level category preferences and service experience
- Explore delivery time, delays and review scores
- Prepare data exports for Tableau

## Important limitations / next steps

- **No finalized numerical findings are claimed here:** rerun and verify calculations, denominators and joins before publishing conclusions.
- Review SQL queries: some are exploratory and may use different order-status filters than the notebook.
- The logistics hub candidate locations are **notes/hypotheses**, not validated optimization results.
- Tableau workbook is a draft; add verified dashboard screenshots and a Tableau Public link after completion.
- Validate and document the RFM scoring rules and segment definitions before describing them as production-ready.

## Data source

Olist, *Brazilian E-Commerce Public Dataset by Olist*, Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Tableau Dashboards

### 1. E-commerce Performance Overview
![Overview Dashboard](images/Olist%20Overview%20Dashboard.png)

### 2. Customer Segmentation & RFM
![Customer Segmentation Dashboard](images/Customer%20Segmentation%20Dashboard.png)
