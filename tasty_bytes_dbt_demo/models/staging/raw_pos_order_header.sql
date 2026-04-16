-- Staging model: raw_pos_order_header
-- Pass-through view of the raw ORDER_HEADER source table.
-- One row per order, capturing the truck, location, customer (nullable),
-- shift context, timestamps, channel, and all monetary totals.
-- ORDER_TS is the freshness anchor used for source freshness checks.
SELECT *
FROM {{ source('tb_101', 'ORDER_HEADER') }}
