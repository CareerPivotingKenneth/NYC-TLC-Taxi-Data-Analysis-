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
)
SELECT 
DATEPART(HOUR, tpep_pickup_datetime) AS HourOfDay,
FORMAT(DATEADD(HOUR, DATEPART(HOUR, tpep_pickup_datetime), '00:00:00'), 'hh:mm tt') AS ReadableHour,
COUNT(*) AS ValidTrips,
CAST(AVG(CAST(DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) AS DECIMAL(18, 4))) / 60.0 AS DECIMAL(10, 2)) AS AvgDurationMinutes
FROM AllTrips
WHERE tpep_dropoff_datetime >= tpep_pickup_datetime
AND DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) BETWEEN 1 AND 14400
GROUP BY DATEPART(HOUR, tpep_pickup_datetime)
ORDER BY HourOfDay ASC;
