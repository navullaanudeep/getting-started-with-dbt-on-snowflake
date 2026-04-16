-- Staging model: raw_pos_truck
-- Pass-through view of the raw TRUCK source table.
-- Describes each food truck's physical attributes (make, model, year),
-- operating territory (primary city, region, country), and ownership type
-- (FRANCHISE_FLAG / FRANCHISE_ID). EV_FLAG identifies electric vehicles.
SELECT *
FROM {{ source('tb_101', 'TRUCK') }}
