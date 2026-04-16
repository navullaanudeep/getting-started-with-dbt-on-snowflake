-- Staging model: raw_pos_country
-- Pass-through view of the raw COUNTRY source table.
-- Provides country/city reference data used for geographic lookups
-- across trucks, orders, and customer records.
SELECT *
FROM {{ source('tb_101', 'COUNTRY') }}
