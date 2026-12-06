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
DailyTrips AS (
SELECT 
CAST(tpep_pickup_datetime AS DATE) AS TripDate,
DATEPART(WEEKDAY, tpep_pickup_datetime) AS DayNumber,
DATENAME(WEEKDAY, tpep_pickup_datetime) AS DayName,
DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) AS DurationSeconds
FROM AllTrips
WHERE tpep_dropoff_datetime >= tpep_pickup_datetime
AND DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) BETWEEN 1 AND 14400
)
SELECT 
DayNumber,
DayName,
COUNT(DISTINCT TripDate) AS TotalCalendarDays,
COUNT(*) AS TotalTrips,
CAST(COUNT(*) * 1.0 / COUNT(DISTINCT TripDate) AS DECIMAL(10, 2)) AS AvgDailyTripVolume,
CAST(AVG(CAST(DurationSeconds AS DECIMAL(18, 4))) / 60.0 AS DECIMAL(10, 2)) AS AvgTripDurationMinutes
FROM DailyTrips
GROUP BY 
DayNumber,
DayName
