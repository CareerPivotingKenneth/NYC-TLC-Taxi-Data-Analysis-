WITH AllPickups AS (
SELECT PULocationID AS LocationCode, COUNT(*) AS Cnt FROM dbo.[YellowTaxi_January ] GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_February GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_March GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_April GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_May GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_June GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_July GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_August GROUP BY PULocationID
UNION ALL
SELECT PULocationID, COUNT(*) FROM dbo.YellowTaxi_September GROUP BY PULocationID
),
AllDropoffs AS (
SELECT DOLocationID AS LocationCode, COUNT(*) AS Cnt FROM dbo.[YellowTaxi_January ] GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_February GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_March GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_April GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_May GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_June GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_July GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_August GROUP BY DOLocationID
UNION ALL
SELECT DOLocationID, COUNT(*) FROM dbo.YellowTaxi_September GROUP BY DOLocationID
),
GroupedPickups AS (
SELECT LocationCode, SUM(Cnt) AS PickupCount FROM AllPickups GROUP BY LocationCode
),
GroupedDropoffs AS (
SELECT LocationCode, SUM(Cnt) AS DropoffCount FROM AllDropoffs GROUP BY LocationCode
)
SELECT 
COALESCE(p.LocationCode, d.LocationCode) AS LocationCode,
COALESCE(p.PickupCount, 0) AS PickupCount,
COALESCE(d.DropoffCount, 0) AS DropoffCount,
COALESCE(p.PickupCount, 0) + COALESCE(d.DropoffCount, 0) AS TotalActivity
FROM GroupedPickups p
FULL OUTER JOIN GroupedDropoffs d 
ON p.LocationCode = d.LocationCode
ORDER BY PickupCount Desc
