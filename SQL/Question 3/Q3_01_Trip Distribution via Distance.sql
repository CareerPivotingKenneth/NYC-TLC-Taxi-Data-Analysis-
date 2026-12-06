WITH AllTrips AS (
SELECT trip_distance FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_February
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_March
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_April
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_May
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_June
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_July
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_August
UNION ALL
SELECT trip_distance FROM dbo.YellowTaxi_September
),
BucketedTrips AS (
SELECT 
CASE 
WHEN trip_distance <= 10.0 THEN CAST(FLOOR((trip_distance - 0.0001) * 5) AS INT)
WHEN trip_distance <= 15.0 THEN 50
WHEN trip_distance <= 20.0 THEN 51
WHEN trip_distance <= 30.0 THEN 52
ELSE 53
END AS BucketIndex
FROM AllTrips
WHERE trip_distance > 0 
AND trip_distance <= 100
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
COUNT(*) AS TotalTrips,
CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(10, 2)) AS ShareOfTripsPercent
FROM BucketedTrips
GROUP BY BucketIndex
ORDER BY BucketIndex ASC;
