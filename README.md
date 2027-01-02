# Blinkit Dark Store Operations Intelligence

I built this project to look at stock-outs and replenishment across a sample network of 12 dark stores in Kolkata. I used Power BI to explore the data and MySQL to write queries around the main operational questions.

The aim was to understand where stock-outs happen most often, which products and categories stand out, and how replenishment patterns differ between stores.

## Dashboard

[**Download the Power BI dashboard**](PowerBI/DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)

The report has two pages:

- **Dark Store & SKU Intelligence** – compares stores, shows when stock-out events occur, and looks at stock-out duration and product-level patterns.
- **SKU & Category Intelligence** – compares categories by stock-out duration and observations, with a view of replenishment duration by store.

Open the PBIX file in Power BI Desktop to use the report and explore the filters and model.

## What I looked at

The project focuses on a few practical questions:

1. Which stores have the most stock-out observations?
2. At what hours do stock-out events occur most often?
3. Which products appear most frequently in the stock-out analysis?
4. Which categories have higher stock-out counts or longer durations?
5. How do replenishment request intervals vary?
6. Are the inventory and capacity measures consistent enough to support operational decisions?

## SQL files

I added four SQL scripts for the main parts of the analysis:

| File | What it looks at |
|---|---|
| [SQ1 – Store stock-outs](SQL/SQ1_highest_store_stockouts.sql) | Stock-out patterns across stores |
| [SQ2 – Frequently stocked-out SKUs](SQL/SQ2_frequently_stocked_out_skus.sql) | Products with repeated stock-out observations and replenishment timing |
| [SQ3 – Category stock-outs](SQL/SQ3_category_stockouts.sql) | Differences between product categories |
| [SQ4 – Inventory health](SQL/SQ4_healthy_inventory_stores.sql) | Store-level inventory indicators and capacity checks |

## A few things that stood out

In the current dashboard, New Town, Jadavpur and Rajarhat are among the stores with higher stock-out observations. Dairy and Fresh Produce also stand out in the category views. Some products, including Mother Dairy Toned Milk 500ml, Apple Royal Gala 4 pcs and Green Chilli 100g, appear prominently in the product-level charts.

The dashboard also shows some utilisation values above 100%. I would want to check the capacity fields and their units before drawing conclusions from those numbers.

These are observations from this project's data, not proof of what causes stock-outs. They are useful starting points for further investigation.

## Project files

- [Power BI report](PowerBI/DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)
- [Power BI notes](PowerBI/README.md)
- [Data dictionary and model notes](Data/README.md)
- [Project report (PDF)](Report/Blinkit_Dark_Store_Operations_Report.pdf)
- [SQL scripts](SQL/)

## Notes and limitations

The repository contains the PBIX, SQL scripts and supporting documentation, but it does not include the raw source dataset. The SQL files are written against the table and column names described in [Data/README.md](Data/README.md); they need to be run against a matching database to verify the results.

I have not claimed that the SQL scripts were independently run against a public copy of the data. Also, inventory snapshots, stock-out events and replenishment requests represent different types of records, so their counts should not be compared or joined without checking the level of detail first.

## Tools used

Power BI Desktop, DAX, MySQL, SQL and GitHub.

## Author

**Abhijeet Raj Chaurasiya** · [GitHub](https://github.com/Abhijeet-Raj-Chaurasiya)
