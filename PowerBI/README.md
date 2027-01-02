# Power BI dashboard

The Power BI report is saved here:

[DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix](DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)

It has two report pages:

1. **Dark Store & SKU Intelligence** – store-level stock-out observations, location view, trends by date and hour, stock-out duration by store and product, stock-out days, and replenishment duration.
2. **SKU & Category Intelligence** – category comparisons, average stock-out duration, stock-out observations, and replenishment duration by store.

## Opening the report

Download the PBIX file and open it in Power BI Desktop. Use the page tabs at the bottom of the report to move between the two pages.

## About the data model

The model contains tables for stores, products, inventory snapshots, stock-out events, orders and replenishment requests. These tables do not all represent the same level of detail. For example, an inventory snapshot is a point-in-time record, while a stock-out event represents an event. Keep that difference in mind when creating or checking measures.

The source dataset is not included in this repository, so refreshing the report may require access to the original data or a matching replacement.

## Screenshots

Dashboard screenshots will be added in a `Screenshots/` folder at the repository root. They are intended as quick previews; the PBIX file is the interactive report.
