CREATE OR REPLACE VIEW `bike-458012.romania_mobility.v_stops_performance` AS
WITH stop_stats AS (
  --We calculate the average time per stop
  SELECT
    stop_id,
    AVG(travel_time_min) AS avg_travel_time
  FROM `bike-458012.romania_mobility.travel_times`
  GROUP BY stop_id 
)
--We merge it with the stops directory to get names and coordinates.
SELECT
  s.stop_id,
  s.stop_name,
  s.stop_lat,
  s.stop_lon,
  ROUND (st.avg_travel_time, 2) AS avg_travel_time
FROM `bike-458012.romania_mobility.stops` s
JOIN stop_stats st ON s.stop_id  = st.stop_id