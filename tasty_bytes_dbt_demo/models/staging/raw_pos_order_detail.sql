-- Staging model: raw_pos_order_detail
-- Pass-through view of the raw ORDER_DETAIL source table.
-- Represents individual line items within an order (one row per item).
-- Joined to ORDER_HEADER on ORDER_ID and to MENU on MENU_ITEM_ID
-- to build the full orders mart model.
SELECT *
FROM {{ source('tb_101', 'ORDER_DETAIL') }}
