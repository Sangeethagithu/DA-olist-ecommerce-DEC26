# Olist E-Commerce Analysis: Why Don't Customers Come Back?

**Status:** In progress. Data loaded and checked; analysis under way.

## Business problem

> You are a data analyst at Olist, a Brazilian online marketplace. Growth comes almost
> entirely from new customers, and very few of them return. Where is the customer
> experience breaking down (delivery, freight cost, seller quality), how much does it hurt
> satisfaction, and which fixes should come first to improve reviews and repeat purchases?

Early baseline from the data: about 3% of customers place a second order, and orders
flatten at roughly 6,000 to 7,000 a month through 2018.

## Questions this project answers

1. How have orders, revenue and average order value trended, and how much comes from first-time versus repeat customers?
2. Which product categories and states drive revenue?
3. What share of orders arrive late versus the estimated date, and where?
4. How much do late deliveries lower review scores?
5. Do repeat customers differ from one-time buyers in their first-order experience?
6. Which sellers combine high revenue with high late rates and low reviews?
7. Where is freight cost a large share of the item price?

## Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
on Kaggle: about 100,000 orders from 2016 to 2018 made on Brazilian marketplaces.
Data provided by **Olist**, released under
[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).

The raw data is **not included** in this repository. To reproduce, download it from Kaggle
and place the CSV files in `data/raw/`.

## Tools

| Tool | Used for |
|---|---|
| SQL Server + SSMS | Data loading, cleaning views, analysis queries (CTEs, window functions) |
| Python (pandas, matplotlib/seaborn, SciPy) | Data audit, statistical testing, charts |
| Power BI Desktop | Data model, DAX measures, dashboard |
| Excel | Quick checks |
| Git / GitHub | Version control |

## Repository structure

```
olist-project/
  sql/            SQL queries (numbered in the order they were written)
  notebooks/      Python analysis
  dashboard/      Power BI file and screenshots
  data_quality_notes.md
  README.md
```

## Data quality

Issues found while loading and checking the data, and how each was handled, are in
[data_quality_notes.md](data_quality_notes.md).

## Key findings

*To be added when the analysis is finished.*

## Limitations

- The data covers 2016 to 2018, so conclusions may not apply today.
- Reviews exist only for part of the orders.
- Relationships between variables (for example, late delivery and low reviews) show
  association, not proven cause.

## Author

Sangeetha Priya Sankar
[LinkedIn](https://www.linkedin.com/in/sangeetha-priya-202919289) | [GitHub profile](#)