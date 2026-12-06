WITH MonthlyHourlyCounts AS (
SELECT DATEPART(HOUR, tpep_dropoff_datetime) AS HourOfDay, COUNT(*) AS Cnt FROM dbo.[YellowTaxi_January ] GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_February GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_March GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_April GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_May GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_June GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_July GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_August GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
UNION ALL
SELECT DATEPART(HOUR, tpep_dropoff_datetime), COUNT(*) FROM dbo.YellowTaxi_September GROUP BY DATEPART(HOUR, tpep_dropoff_datetime)
)
SELECT 
HourOfDay,
FORMAT(DATEADD(HOUR, HourOfDay, '00:00:00'), 'hh:mm tt') AS ReadableTime,
SUM(Cnt) AS TotalTransactions
FROM MonthlyHourlyCounts
GROUP BY HourOfDay
ORDER BY HourOfDay ASC
