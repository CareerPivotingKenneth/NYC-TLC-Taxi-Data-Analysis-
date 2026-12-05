WITH AllTrips AS (
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_February
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_March
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_April
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_May
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_June
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_July
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_August
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance FROM dbo.YellowTaxi_September
),
BucketedTrips AS (
SELECT 
CASE 
WHEN trip_distance <= 10.0 THEN CAST(FLOOR((trip_distance - 0.0001) * 5) AS INT)
WHEN trip_distance <= 15.0 THEN 50
WHEN trip_distance <= 20.0 THEN 51
WHEN trip_distance <= 30.0 THEN 52
ELSE 53
END AS BucketIndex,
trip_distance,
DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) AS DurationSeconds,
trip_distance / (DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) / 3600.0) AS TripSpeedMPH
FROM AllTrips
WHERE trip_distance > 0.1 
AND trip_distance <= 100
AND tpep_dropoff_datetime > tpep_pickup_datetime
AND DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) BETWEEN 60 AND 14400
)
SELECT 
BucketIndex,
CASE 
WHEN BucketIndex < 50 THEN 
CAST(CAST(BucketIndex * 0.2 AS DECIMAL(4, 1)) AS VARCHAR(10)) + ' - ' + 
CAST(CAST((BucketIndex + 1) * 0.2 AS DECIMAL(4, 1)) AS VARCHAR(10)) + ' miles'
WHEN BucketIndex = 50 THEN '10.1 - 15.0 miles'
WHEN BucketIndex = 51 THEN '15.1 - 20.0 miles (JFK Airport range)'
WHEN BucketIndex = 52 THEN '20.1 - 30.0 miles'
ELSE '30.1 - 100.0 miles'
END AS DistanceGroup,
COUNT(*) AS ValidTrips,
CAST(SUM(CAST(trip_distance AS DECIMAL(18, 4))) / (SUM(CAST(DurationSeconds AS BIGINT)) / 3600.0) AS DECIMAL(10, 2)) AS WeightedSpeedMPH,
CAST(AVG(CAST(TripSpeedMPH AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS TripLevelAvgSpeedMPH
FROM BucketedTrips
WHERE TripSpeedMPH BETWEEN 1 AND 80
GROUP BY BucketIndex
ORDER BY BucketIndex ASC
