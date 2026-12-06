WITH AllTransactions AS (
SELECT tpep_dropoff_datetime FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_February
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_March
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_April
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_May
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_June
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_July
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_August
UNION ALL
SELECT tpep_dropoff_datetime FROM dbo.YellowTaxi_September
),
DailyCounts AS (
SELECT 
CAST(tpep_dropoff_datetime AS DATE) AS TripDate,
CASE 
WHEN DATENAME(WEEKDAY, tpep_dropoff_datetime) IN ('Saturday', 'Sunday') THEN 'Weekend'
ELSE 'Weekday'
END AS DayType,
COUNT(*) AS DailyTransactions
FROM AllTransactions
GROUP BY 
CAST(tpep_dropoff_datetime AS DATE),
CASE 
WHEN DATENAME(WEEKDAY, tpep_dropoff_datetime) IN ('Saturday', 'Sunday') THEN 'Weekend'
ELSE 'Weekday'
END
)
SELECT 
DayType,
COUNT(*) AS NumberOfDays,
SUM(DailyTransactions) AS TotalTransactions,
AVG(CAST(DailyTransactions AS DECIMAL(18, 2))) AS AvgTransactionsPerDay
FROM DailyCounts
GROUP BY DayType
ORDER BY DayType ASC
