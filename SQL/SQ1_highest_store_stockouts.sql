-- SQ1 | Dark-store stock-out concentration and time-of-day patterns
-- MySQL 8.0 | Analysis window: 2026-03-01 through 2026-06-28
-- Grain note: inventory_snapshots counts snapshot observations; stockout_events counts incidents.

-- 1A. Snapshot-level stock-out observations by store and contribution to network total.
WITH store_stockouts AS (
    SELECT
        ds.dark_store_id,
        ds.store_name,
        COUNT(*) AS stockout_observations
    FROM inventory_snapshots AS i
    INNER JOIN dark_stores AS ds
        ON ds.dark_store_id = i.dark_store_id
    WHERE i.snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
      AND UPPER(i.is_stockout) = 'TRUE'
    GROUP BY ds.dark_store_id, ds.store_name
)
SELECT
    dark_store_id,
    store_name,
    stockout_observations,
    ROUND(
        100.0 * stockout_observations /
        NULLIF(SUM(stockout_observations) OVER (), 0),
        2
    ) AS network_stockout_share_pct
FROM store_stockouts
ORDER BY stockout_observations DESC;

-- 1B. Stock-out event counts by hour of day.
SELECT
    HOUR(stockout_started_at) AS stockout_start_hour,
    COUNT(*) AS stockout_event_count
FROM stockout_events
WHERE stockout_started_at >= '2026-03-01 00:00:00'
  AND stockout_started_at <  '2026-06-29 00:00:00'
GROUP BY HOUR(stockout_started_at)
ORDER BY stockout_start_hour;

-- 1C. Cumulative observed outage duration by store.
SELECT
    ds.dark_store_id,
    ds.store_name,
    ROUND(SUM(COALESCE(se.duration_hours_observed, 0)), 2) AS cumulative_outage_hours
FROM stockout_events AS se
INNER JOIN dark_stores AS ds
    ON ds.dark_store_id = se.dark_store_id
WHERE se.stockout_started_at >= '2026-03-01 00:00:00'
  AND se.stockout_started_at <  '2026-06-29 00:00:00'
GROUP BY ds.dark_store_id, ds.store_name
ORDER BY cumulative_outage_hours DESC;
