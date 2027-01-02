# Blinkit Dark Store Stock-Out & Operations Intelligence

An end-to-end portfolio project combining **Power BI dashboarding**, **MySQL analysis**, and operational recommendations to investigate stock-out patterns across a 12-store Kolkata dark-store network.

[![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](PowerBI/DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](SQL/)
[![Project](https://img.shields.io/badge/Portfolio_Project-Operations_Analytics-087F5B?style=for-the-badge)](#project-deliverables)

## Project at a glance

| Area | Scope |
|---|---|
| Business domain | Quick commerce / dark-store operations |
| Geography | Kolkata, India |
| Network | 12 dark stores |
| Analysis window | 1 March 2026 – 28 June 2026 |
| BI deliverable | Two-page interactive Power BI report |
| SQL deliverable | Four stakeholder-question scripts for MySQL 8.0 |
| Primary themes | Stock-out concentration, SKU risk, category performance, replenishment, capacity |

## Dashboard preview

The report has two pages. Select either image to view it at full size.

### 1. Dark Store & SKU Intelligence

![Dark Store & SKU Intelligence](Screenshots/01-dark-store-sku-intelligence.png)

This page looks at stock-out activity across stores and products, including location, monthly trends, hourly patterns, stock-out duration, and replenishment.

### 2. SKU & Category Intelligence

![SKU & Category Intelligence](Screenshots/02-sku-category-intelligence.png)

This page compares stock-out duration and observation volume across product categories, along with category contribution and replenishment duration.

## Project deliverables

### 1. Interactive Power BI dashboard

**[Open or download the Power BI report (.pbix)](PowerBI/DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)**

The PBIX is the interactive deliverable. Open it in Power BI Desktop to inspect visuals, filters, measures, and the semantic model.

### 2. SQL analysis

| Script | Stakeholder question | Main techniques |
|---|---|---|
| [SQ1 — Store stock-outs](SQL/SQ1_highest_store_stockouts.sql) | Where and when are stock-outs concentrated? | CTEs, window aggregation, date/time grouping |
| [SQ2 — SKU risk](SQL/SQ2_frequently_stocked_out_skus.sql) | Which SKUs repeatedly stock out, and how frequently are replenishments requested? | Aggregation, `LAG()`, timestamp intervals |
| [SQ3 — Category analysis](SQL/SQ3_category_stockouts.sql) | Which categories contribute most to stock-out observations and outage duration? | Conditional dimensions, aggregation, contribution share |
| [SQ4 — Store benchmarking](SQL/SQ4_healthy_inventory_stores.sql) | Which stores have healthier inventory indicators, and where are capacity metrics anomalous? | CTEs, independent fact aggregation, data-quality audit |

### 3. Supporting documentation

- [Data model and data dictionary](Data/README.md)
- [Executive report (PDF)](Report/Blinkit_Dark_Store_Operations_Report.pdf)
- [Power BI report notes](PowerBI/README.md)

## Business questions addressed

1. Which dark stores account for the largest share of stock-out observations?
2. At what hours do stock-out events start most frequently?
3. Which SKUs experience repeated stock-outs or long observed outage durations?
4. Which product categories contribute most to stock-out observations and duration?
5. How do replenishment request intervals differ across store-SKU pairs?
6. Which stores appear healthier on stock-out and reorder indicators?
7. Are storage-capacity utilization values reliable enough to guide operational decisions?

## Selected observations

The dashboard and accompanying analysis highlight the following patterns in the supplied project data:

- New Town, Jadavpur, and Rajarhat appear among the highest stock-out-observation stores.
- The hourly distribution shows a pronounced evening concentration, including a high count around 22:00.
- Dairy and Fresh Produce are prominent in category-level stock-out observations and duration.
- Mother Dairy Toned Milk 500ml, Apple Royal Gala 4 pcs, and Green Chilli 100g appear among the high-risk products in the dashboard analysis.
- Some calculated storage-utilization values exceed 100%; these should be treated as a data-definition or unit-validation issue, not as proof of physical over-capacity.

These are descriptive findings from the project model. They should not be interpreted as causal conclusions without further testing.

## Analytical method and data-quality controls

The analysis keeps the grains of the underlying facts separate:

- **Inventory snapshots** are used for stock-out observations and below-reorder-point percentages.
- **Stock-out events** are used for event counts and observed outage-duration metrics.
- **Replenishment requests** are used for request cadence and supplier fill-rate metrics.
- **Order items** are used for product demand context where the necessary time relationship is available.

Important distinctions:

- A snapshot-level stock-out observation is not necessarily a unique stock-out incident.
- Time between replenishment requests is not the same as supplier delivery lead time.
- Fact tables should be aggregated to the required grain before joining, to avoid row multiplication.
- Utilization above 100% requires validation of numerator/denominator units and capacity definitions.

## Repository structure

```text
.
├── Data/
│   └── README.md
├── PowerBI/
│   ├── DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix
│   └── README.md
├── Report/
│   └── Blinkit_Dark_Store_Operations_Report.pdf
├── Screenshots/
│   ├── 01-dark-store-sku-intelligence.png
│   └── 02-sku-category-intelligence.png
├── SQL/
│   ├── SQ1_highest_store_stockouts.sql
│   ├── SQ2_frequently_stocked_out_skus.sql
│   ├── SQ3_category_stockouts.sql
│   └── SQ4_healthy_inventory_stores.sql
└── README.md
```

## Reproducibility and limitations

- The PBIX report and SQL scripts are included; the underlying raw source tables are not published in this repository.
- The SQL scripts are documented against the schema in [Data/README.md](Data/README.md). Run them against a database with matching table and column names before treating their results as independently reproduced.
- The SQL scripts have not been represented as independently executed or validated against a publicly available database dump.
- Dashboard visuals and measures may use model-specific transformations. Review the PBIX model and measure definitions when reconciling results with SQL output.

## Tools

**Power BI Desktop · MySQL 8.0 · SQL · DAX · Data Modeling · Operations Analytics · GitHub**

## Author

**Abhijeet Raj Chaurasiya**  
[GitHub profile](https://github.com/Abhijeet-Raj-Chaurasiya)
