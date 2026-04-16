-- Staging model: raw_pos_franchise
-- Pass-through view of the raw FRANCHISE source table.
-- Contains owner contact details for each franchise. Joined to
-- the TRUCK table via FRANCHISE_ID to resolve franchisee names
-- in downstream mart models.
SELECT *
FROM {{ source('tb_101', 'FRANCHISE') }}
