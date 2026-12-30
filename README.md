# Dataset Architecture & Data Dictionary

This document describes the relational model used for the Blinkit dark-store stock-out analysis. The analysis window is **1 March 2026 to 28 June 2026** and the stated network scope is 12 Kolkata dark stores.

## Model overview

The model separates periodic inventory snapshots from transactional events. Do not combine their counts as if they represented the same grain.

| Table | Role | Grain |
|---|---|---|
| `dark_stores` | Dimension | One row per dark store |
| `products` | Dimension | One row per SKU |
| `inventory_snapshots` | Fact | Store-SKU-date snapshot |
| `stockout_events` | Fact | One stock-out event |
| `replenishments` | Fact | One replenishment request |
| `order_items` | Fact | One order line item |

## Key fields

### dark_stores
- `dark_store_id`: store identifier (primary key)
- `store_name`: descriptive store name
- `locality`: locality / catchment
- `city`: city name

### products
- `sku_id`: SKU identifier (primary key)
- `product_name`: product description
- `category`: merchandise category
- `is_perishable`: `TRUE` / `FALSE` indicator

### inventory_snapshots
- `dark_store_id`, `sku_id`: store and product keys
- `snapshot_date`: snapshot date
- `available_qty`: shelf quantity at snapshot
- `reorder_point`: minimum inventory threshold
- `is_stockout`: string boolean (`TRUE` / `FALSE`)
- `estimated_storage_units_used_store`: recorded storage usage
- `store_storage_capacity_units`: configured capacity

### stockout_events
- `dark_store_id`, `sku_id`: store and product keys
- `stockout_started_at`: event start timestamp
- `stockout_observed_end_at`: observed resolution timestamp
- `duration_hours_observed`: recorded duration in hours

### replenishments
- `dark_store_id`, `sku_id`: store and product keys
- `requested_at`: request timestamp
- `supplier_fill_rate`: delivered/requested ratio (0–1)

### order_items
- `order_id`: customer order identifier
- `sku_id`: product key
- `quantity`: units ordered

## Analytical guardrails

1. **Snapshot observations are not distinct events.** Count `inventory_snapshots` rows where `is_stockout = 'TRUE'` for snapshot-level stock-out observations.
2. **Event durations belong to `stockout_events`.** Use `duration_hours_observed` for outage-duration reporting.
3. **Avoid fact-table fan-out.** Aggregate each fact table to the required key before joining multiple facts.
4. **Capacity utilization above 100% is a data-quality signal.** Validate unit definitions and capacity baselines before interpreting it as physical occupancy.
5. **Replenishment request cadence is not delivery lead time.** The interval between `requested_at` values measures request frequency, not supplier fulfilment duration.
6. **Demand analysis needs an explicit relationship.** The documented `order_items` fields do not include an order timestamp, so time-window analysis requires a related order header/date table.

## SQL entry points

- [SQ1 — Store stock-out concentration](../SQL/SQ1_highest_store_stockouts.sql)
- [SQ2 — Chronic SKU and replenishment cadence](../SQL/SQ2_frequently_stocked_out_skus.sql)
- [SQ3 — Category and perishability](../SQL/SQ3_category_stockouts.sql)
- [SQ4 — Store benchmarking and capacity audit](../SQL/SQ4_healthy_inventory_stores.sql)
