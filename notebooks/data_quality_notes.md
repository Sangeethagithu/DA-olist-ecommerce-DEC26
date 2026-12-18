# Data Quality Notes: Olist E-Commerce Analysis

Last updated: 2026-12-18
Source: Olist Brazilian E-Commerce Public Dataset (Kaggle, CC BY-NC-SA 4.0)

## 1. Load verification

| Table | Rows in SQL Server | Matches CSV |
|---|---|---|
| orders | 99,441 | Yes |
| order_items | 112,650 | Yes |
| order_payments | 103,886 | Yes |
| order_reviews | 99,224 | Yes (see note 8) |
| customers | 99,441 | Yes |
| sellers | 3,095 | Yes |
| products | 32,951 | Yes |
| category_translation | 71 | Yes (after fix, see note 1) |

Data types checked: date columns are datetime2, price/freight/payment values are decimal.

## 2. Issues found and how they were handled

1. **Header row imported as data.** category_translation loaded 72 rows instead of 71 and
   columns were named column1/column2. Deleted the header row and renamed the columns.
2. **Categories with no English translation.** `pc_gamer` and
   `portateis_cozinha_e_preparadores_de_alimentos` are used by products but missing from
   the translation file. Handled with COALESCE fallback to the Portuguese name; source
   table left unchanged.
3. **Products with no category.** 610 products have no category. Labeled `unknown`.
4. **Impact of items 2 and 3 combined:** 623 products (1.9% of 32,951),
   1,627 order lines (1.4% of 112,650), R$185,049.76 of item revenue
   (1.3% of total).
5. **Delivered orders with no delivery date.** 8 orders have status "delivered" but an
   empty delivery date (96,478 vs 96,470). Excluded from delivery-time calculations.
6. **Non-delivered orders.** 2,963 orders (2.98%) are shipped, canceled, unavailable,
   invoiced, processing, created or approved. Excluded from revenue and delivery analysis.
7. **Limited time coverage.** Delivered orders run Sep 2016 to Aug 2018. 2016 is too thin
   for trends (Sep: 1 order, Oct: 265, Nov: none, Dec: 1). Trend analysis uses
   Jan 2017 to Aug 2018.
8. **Review comments dropped on purpose.** Comment text contains line breaks that break the
   SQL Server import wizard and is not needed for this analysis. Loaded a 5-column version
   (review_id, order_id, review_score, creation date, answer timestamp).
9. **Geolocation table not loaded.** About 1M rows, not needed (state and city are in
   customers and sellers), and joining it directly would duplicate rows.

## 3. Definitions used

- **Revenue** = SUM(order_items.price). Excludes freight_value. Delivered orders only,
  unless stated.
- **Customer** = customer_unique_id (customer_id changes with every order).
- **Late order** = delivered date later than estimated date, among delivered orders
  that have a delivery date.
- **Analysis window** = Jan 2017 to Aug 2018.

## 4. Day 1 baseline numbers (to re-verify later)

- Delivered orders: 96,478 (97.02% of all orders)
- Unique customers with a delivered order: 93,358; repeat customers: 2,801 (3.00%)
- Average delivery time: 12.5 days; late deliveries: 8.11%
- Monthly orders rise from 750 (Jan 2017) to about 6,000-7,000 a month through 2018.
  Peak: Nov 2017 with 7,289 orders (cause not yet checked).

## 5. To check on Day 2

- Are review_id values unique? Do some orders have more than one review?
- Does every order have at least one item?
- Do payment totals match item totals + freight?
- Any delivery dates before the purchase date?
- What explains the Nov 2017 spike? (Hypothesis only: a sales event.)
- DATEDIFF(day) counts date boundaries, not exact days; compare with hours / 24.0.

## 6. Environment notes

- Windows Smart App Control blocked the Python-to-SQL-Server driver (pyodbc).
  Loaded data with SSMS Import Flat File instead. Python analysis uses CSV exports
  from SQL Server.