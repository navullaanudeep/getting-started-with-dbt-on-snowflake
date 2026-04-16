-- Staging model: raw_pos_location
-- Pass-through view of the raw LOCATION source table.
-- Represents physical sales locations (e.g., street corners, events)
-- where food trucks operate. Each location has a globally unique
-- Placekey identifier for geospatial enrichment.
SELECT *
FROM {{ source('tb_101', 'LOCATION') }}
