WITH AllTrips AS (
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_February
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_March
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_April
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_May
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_June
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_July
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_August
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime FROM dbo.YellowTaxi_September
),
BucketedTrips AS (
SELECT 
CASE 
WHEN DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) <= 300 THEN 0
ELSE (DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) - 1) / 300
END AS BucketIndex
FROM AllTrips
WHERE DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) BETWEEN 1 AND 14400
)
SELECT 
BucketIndex,
CASE 
WHEN BucketIndex = 0 THEN '0 - 5 mins'
ELSE CAST((BucketIndex * 5) + 1 AS VARCHAR(10)) + ' - ' + CAST((BucketIndex + 1) * 5 AS VARCHAR(10)) + ' mins'
END AS DurationGroup,
COUNT(*) AS TotalTrips,
CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(10, 3)) AS ShareOfTripsPercent
FROM BucketedTrips
GROUP BY BucketIndex
ORDER BY BucketIndex ASC;
