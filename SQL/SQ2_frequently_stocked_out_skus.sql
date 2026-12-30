-- SQ2 | Chronic SKU stock-outs and replenishment request cadence
-- MySQL 8.0 | Snapshot and event measures are kept at their native grains.

-- 2A. SKU-level snapshot stock-out observations and distinct affected days.
SELECT
    p.sku_id,
    p.product_name,
    p.category,
    COUNT(*) AS stockout_observations,
    COUNT(DISTINCT i.snapshot_date) AS stockout_days
FROM inventory_snapshots AS i
INNER JOIN products AS p
    ON p.sku_id = i.sku_id
WHERE i.snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
  AND UPPER(i.is_stockout) = 'TRUE'
GROUP BY p.sku_id, p.product_name, p.category
ORDER BY stockout_days DESC, stockout_observations DESC;

-- 2B. SKU-level cumulative observed outage hours from transactional events.
SELECT
    p.sku_id,
    p.product_name,
    p.category,
    COUNT(*) AS stockout_event_count,
    ROUND(SUM(COALESCE(se.duration_hours_observed, 0)), 2) AS total_outage_hours,
    ROUND(AVG(se.duration_hours_observed), 2) AS average_outage_hours
FROM stockout_events AS se
INNER JOIN products AS p
    ON p.sku_id = se.sku_id
WHERE se.stockout_started_at >= '2026-03-01 00:00:00'
  AND se.stockout_started_at <  '2026-06-29 00:00:00'
GROUP BY p.sku_id, p.product_name, p.category
ORDER BY total_outage_hours DESC;

-- 2C. Average time between replenishment requests for each store-SKU pair.
WITH request_intervals AS (
    SELECT
        dark_store_id,
        sku_id,
        requested_at,
        LAG(requested_at) OVER (
            PARTITION BY dark_store_id, sku_id
            ORDER BY requested_at
        ) AS previous_requested_at
    FROM replenishments
    WHERE requested_at >= '2026-03-01 00:00:00'
      AND requested_at <  '2026-06-29 00:00:00'
)
SELECT
    ds.store_name,
    p.product_name,
    COUNT(*) AS request_count,
    ROUND(AVG(
        TIMESTAMPDIFF(MINUTE, previous_requested_at, requested_at) / 60.0
    ), 2) AS avg_hours_between_requests
FROM request_intervals AS r
INNER JOIN dark_stores AS ds
    ON ds.dark_store_id = r.dark_store_id
INNER JOIN products AS p
    ON p.sku_id = r.sku_id
WHERE previous_requested_at IS NOT NULL
GROUP BY ds.store_name, p.product_name
ORDER BY avg_hours_between_requests, request_count DESC;
