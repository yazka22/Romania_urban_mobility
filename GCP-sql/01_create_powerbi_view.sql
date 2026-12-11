CREATE OR REPLACE VIEW `bike-458012.romania_mobility.v_powerbi_transit` AS
WITH raw_data AS (
  SELECT
    route_id,
    hour,
    trip_id,
    travel_time_min
  FROM `bike-458012.romania_mobility.travel_times`

),
aggregated AS(
  SELECT
    route_id,
    hour,
    ROUND(AVG(travel_time_min), 2) AS avg_travel_time,
    COUNT(DISTINCT trip_id)AS number_of_trips,
    MAX(travel_time_min) AS max_travel_time
  FROM raw_data
  GROUP BY route_id, hour
)
SELECT * FROM aggregated