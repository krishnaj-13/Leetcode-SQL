WITH aver AS (
    SELECT 
        driver_id,
        AVG(CASE WHEN MONTH(trip_date) IN (1,2,3,4,5,6) THEN (distance_km / fuel_consumed) END) AS first_half_avg,
        AVG(CASE WHEN MONTH(trip_date) IN (7,8,9,10,11,12) THEN (distance_km / fuel_consumed) END) AS second_half_avg
    FROM trips
    GROUP BY driver_id
)
SELECT 
    d.driver_id,
    d.driver_name,
    ROUND(a.first_half_avg, 2) AS first_half_avg,
    ROUND(a.second_half_avg, 2) AS second_half_avg,
    ROUND(a.second_half_avg - a.first_half_avg, 2) AS efficiency_improvement
FROM drivers d
JOIN aver a ON d.driver_id = a.driver_id
WHERE (a.second_half_avg - a.first_half_avg) > 0
ORDER BY efficiency_improvement DESC, d.driver_name;