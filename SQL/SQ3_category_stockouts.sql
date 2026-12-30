-- SQ3 | Category contribution and perishability analysis
-- MySQL 8.0 | Keep snapshot observations separate from event-duration metrics.

-- 3A. Category-level stock-out snapshot observations and network share.
WITH category_counts AS (
    SELECT
        p.category,
        p.is_perishable,
        COUNT(*) AS stockout_observations
    FROM inventory_snapshots AS i
    INNER JOIN products AS p
        ON p.sku_id = i.sku_id
    WHERE i.snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
      AND UPPER(i.is_stockout) = 'TRUE'
    GROUP BY p.category, p.is_perishable
)
SELECT
    category,
    is_perishable,
    stockout_observations,
    ROUND(
        100.0 * stockout_observations /
        NULLIF(SUM(stockout_observations) OVER (), 0),
        2
    ) AS network_contribution_pct
FROM category_counts
ORDER BY stockout_observations DESC;

-- 3B. Category-level duration metrics from stock-out events.
SELECT
    p.category,
    p.is_perishable,
    COUNT(*) AS stockout_event_count,
    ROUND(SUM(COALESCE(se.duration_hours_observed, 0)), 2) AS total_outage_hours,
    ROUND(AVG(se.duration_hours_observed), 2) AS average_outage_hours
FROM stockout_events AS se
INNER JOIN products AS p
    ON p.sku_id = se.sku_id
WHERE se.stockout_started_at >= '2026-03-01 00:00:00'
  AND se.stockout_started_at <  '2026-06-29 00:00:00'
GROUP BY p.category, p.is_perishable
ORDER BY total_outage_hours DESC;

-- 3C. Category-level stock-out snapshot observations by store.
SELECT
    ds.store_name,
    p.category,
    COUNT(*) AS stockout_observations
FROM inventory_snapshots AS i
INNER JOIN dark_stores AS ds
    ON ds.dark_store_id = i.dark_store_id
INNER JOIN products AS p
    ON p.sku_id = i.sku_id
WHERE i.snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
  AND UPPER(i.is_stockout) = 'TRUE'
GROUP BY ds.store_name, p.category
ORDER BY ds.store_name, stockout_observations DESC;
