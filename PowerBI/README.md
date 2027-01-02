# Power BI Dashboard

## Report file

[DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix](DARK_STORE_OPERATIONS_INTELLIGENCE_Dashboard.pbix)

The PBIX contains the interactive two-page **Dark Store Operations Intelligence** report.

## Dashboard pages

1. **Dark Store & SKU Intelligence** — store distribution, geographic view, monthly and hourly trends, stock-out duration, SKU-level duration and stock-out days, and replenishment duration.
2. **SKU & Category Intelligence** — average stock-out duration by category, stock-out observations by category, category contribution, and average replenishment duration by store.

## Preview images

The full-size dashboard screenshots are available in the repository's [Screenshots folder](../Screenshots/):

- [Dark Store & SKU Intelligence](../Screenshots/01-dark-store-sku-intelligence.png)
- [SKU & Category Intelligence](../Screenshots/02-sku-category-intelligence.png)

## Open the report

1. Download the PBIX file from this folder.
2. Open it with Power BI Desktop.
3. If Power BI requests a data-source or privacy-level setting, review it before applying any changes.
4. Use the page tabs at the bottom to switch between the two report pages.
5. Inspect the model and measures in Model view / Data view as required.

## Model notes

The model includes store, product, inventory, stock-out, order, and replenishment entities. The intended analytical grains differ: inventory snapshots are periodic observations, stock-out events are incidents, and replenishments are requests. Keep those grains separate when validating measures or recreating the analysis in SQL.

## Data availability

The PBIX is the interactive report deliverable. The repository does not include the raw source dataset, so another analyst will need a compatible dataset to independently refresh or reproduce the model.
