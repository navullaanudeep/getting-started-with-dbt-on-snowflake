-- Staging model: raw_customer_customer_loyalty
-- Pass-through view of the raw CUSTOMER_LOYALTY source table.
-- Profiles for enrolled loyalty program members including demographics
-- (age, gender, marital status, children count) and contact info.
-- Joined to ORDER_HEADER on CUSTOMER_ID; note that not all orders
-- have a matching loyalty customer (guest orders have no CUSTOMER_ID).
SELECT *
FROM {{ source('tb_101', 'CUSTOMER_LOYALTY') }}
