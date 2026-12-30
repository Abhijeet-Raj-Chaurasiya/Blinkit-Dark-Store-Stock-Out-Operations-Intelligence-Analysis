-- SQ4 | Healthier-store benchmarking and capacity-utilization audit
-- MySQL 8.0 | Each fact table is aggregated independently to avoid join fan-out.

WITH inventory_by_store AS (
    SELECT
        dark_store_id,
        COUNT(*) AS snapshot_count,
        SUM(CASE WHEN UPPER(is_stockout) = 'TRUE' THEN 1 ELSE 0 END) AS stockout_observations,
        SUM(CASE WHEN available_qty < reorder_point THEN 1 ELSE 0 END) AS below_reorder_observations,
        AVG(
            CASE
                WHEN store_storage_capacity_units > 0
                THEN 100.0 * estimated_storage_units_used_store /
                     store_storage_capacity_units
                ELSE NULL
            END
        ) AS avg_storage_utilization_pct
    FROM inventory_snapshots
    WHERE snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
    GROUP BY dark_store_id
),
supplier_by_store AS (
    SELECT
        dark_store_id,
        AVG(supplier_fill_rate) AS avg_supplier_fill_rate,
        COUNT(*) AS replenishment_request_count
    FROM replenishments
    WHERE requested_at >= '2026-03-01 00:00:00'
      AND requested_at <  '2026-06-29 00:00:00'
    GROUP BY dark_store_id
)
SELECT
    ds.dark_store_id,
    ds.store_name,
    i.snapshot_count,
    i.stockout_observations,
    ROUND(
        100.0 * i.below_reorder_observations /
        NULLIF(i.snapshot_count, 0),
        2
    ) AS below_reorder_observation_pct,
    ROUND(i.avg_storage_utilization_pct, 2) AS avg_storage_utilization_pct,
    ROUND(100.0 * s.avg_supplier_fill_rate, 2) AS avg_supplier_fill_rate_pct,
    s.replenishment_request_count
FROM inventory_by_store AS i
INNER JOIN dark_stores AS ds
    ON ds.dark_store_id = i.dark_store_id
LEFT JOIN supplier_by_store AS s
    ON s.dark_store_id = i.dark_store_id
ORDER BY i.stockout_observations ASC, below_reorder_observation_pct ASC;

-- Audit: identify records where calculated utilization exceeds 100%.
SELECT
    dark_store_id,
    snapshot_date,
    estimated_storage_units_used_store,
    store_storage_capacity_units,
    ROUND(
        100.0 * estimated_storage_units_used_store /
        NULLIF(store_storage_capacity_units, 0),
        2
    ) AS calculated_utilization_pct
FROM inventory_snapshots
WHERE snapshot_date BETWEEN '2026-03-01' AND '2026-06-28'
  AND store_storage_capacity_units > 0
  AND estimated_storage_units_used_store > store_storage_capacity_units
ORDER BY calculated_utilization_pct DESC;
