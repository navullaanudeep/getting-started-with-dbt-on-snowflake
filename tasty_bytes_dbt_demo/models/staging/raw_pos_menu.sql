-- Staging model: raw_pos_menu
-- Pass-through view of the raw MENU source table.
-- Contains every menu item offered across all truck brands,
-- including pricing (cost and sale price in USD) and a semi-structured
-- health metrics object (MENU_ITEM_HEALTH_METRICS_OBJ) with
-- nutritional details stored as a Snowflake VARIANT column.
SELECT *
FROM {{ source('tb_101', 'MENU') }}
