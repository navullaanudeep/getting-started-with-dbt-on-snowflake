-- Mart model: customer_loyalty_metrics
-- Materialized as a TABLE for query performance.
--
-- Grain: one row per loyalty program customer.
-- Aggregates all completed orders for each loyalty member to produce
-- lifetime spend and location visit metrics. Guest orders (no customer_id)
-- are excluded by the INNER JOIN on CUSTOMER_LOYALTY.
--
-- Key metrics:
--   total_sales              - lifetime ORDER_TOTAL spend across all orders
--   visited_location_ids_array - de-duplicated array of location IDs the
--                               customer has ordered from (Snowflake ARRAY type)
SELECT
    -- Customer identity & contact
    cl.customer_id,
    cl.city,
    cl.country,
    cl.first_name,
    cl.last_name,
    cl.phone_number,
    cl.e_mail,

    -- Aggregated order metrics
    SUM(oh.order_total)                    AS total_sales,
    ARRAY_AGG(DISTINCT oh.location_id)     AS visited_location_ids_array

FROM {{ ref('raw_customer_customer_loyalty') }} cl

-- INNER JOIN ensures only customers with at least one order are included
JOIN {{ ref('raw_pos_order_header') }} oh
    ON cl.customer_id = oh.customer_id

-- Group by all non-aggregated customer attributes
GROUP BY
    cl.customer_id,
    cl.city,
    cl.country,
    cl.first_name,
    cl.last_name,
    cl.phone_number,
    cl.e_mail
