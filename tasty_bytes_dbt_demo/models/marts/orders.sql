-- Mart model: orders
-- Materialized as a TABLE for query performance.
--
-- Grain: one row per order line item (ORDER_DETAIL_ID).
-- Combines every dimension needed for order-level reporting by
-- joining the POS transaction tables with truck, menu, franchise,
-- location, and optional loyalty-customer context.
--
-- Join strategy:
--   INNER JOINs are used for required relationships (every order line
--   must have a header, truck, menu item, franchise, and location).
--   LEFT JOIN is used for CUSTOMER_LOYALTY because guest orders
--   (no loyalty account) must still be included in the output.
SELECT
    -- Order identifiers
    oh.order_id,
    oh.truck_id,
    oh.order_ts,
    od.order_detail_id,
    od.line_number,

    -- Truck & brand context
    m.truck_brand_name,
    m.menu_type,
    t.primary_city,
    t.region,
    t.country,
    t.franchise_flag,
    t.franchise_id,

    -- Franchisee contact info (resolved from FRANCHISE via truck)
    f.first_name AS franchisee_first_name,
    f.last_name  AS franchisee_last_name,

    -- Location where the order was placed
    l.location_id,

    -- Loyalty customer demographics (NULL for guest orders)
    cl.customer_id,
    cl.first_name,
    cl.last_name,
    cl.e_mail,
    cl.phone_number,
    cl.children_count,
    cl.gender,
    cl.marital_status,

    -- Menu item details for the line item
    od.menu_item_id,
    m.menu_item_name,
    od.quantity,
    od.unit_price,
    od.price,           -- quantity * unit_price (pre-discount line total)

    -- Order-level monetary totals (repeated across all lines of the same order)
    oh.order_amount,
    oh.order_tax_amount,
    oh.order_discount_amount,
    oh.order_total

FROM {{ ref('raw_pos_order_detail') }} od

-- Attach order-level metadata to each line item
JOIN {{ ref('raw_pos_order_header') }} oh
    ON od.order_id = oh.order_id

-- Resolve truck attributes from the order header
JOIN {{ ref('raw_pos_truck') }} t
    ON oh.truck_id = t.truck_id

-- Resolve menu item name and truck brand from the line item
JOIN {{ ref('raw_pos_menu') }} m
    ON od.menu_item_id = m.menu_item_id

-- Resolve franchisee name from the truck's franchise
JOIN {{ ref('raw_pos_franchise') }} f
    ON t.franchise_id = f.franchise_id

-- Resolve physical location where the order was fulfilled
JOIN {{ ref('raw_pos_location') }} l
    ON oh.location_id = l.location_id

-- Optionally enrich with loyalty customer profile (guest orders will be NULL)
LEFT JOIN {{ ref('raw_customer_customer_loyalty') }} cl
    ON oh.customer_id = cl.customer_id
