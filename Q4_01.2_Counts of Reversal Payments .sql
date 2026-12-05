WITH AllTrips AS (
    SELECT 'January'   AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.[YellowTaxi_January ]
    UNION ALL
    SELECT 'February'  AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_February
    UNION ALL
    SELECT 'March'     AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_March
    UNION ALL
    SELECT 'April'     AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_April
    UNION ALL
    SELECT 'May'       AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_May
    UNION ALL
    SELECT 'June'      AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_June
    UNION ALL
    SELECT 'July'      AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_July
    UNION ALL
    SELECT 'August'    AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_August
    UNION ALL
    SELECT 'September' AS SourceMonth, tpep_pickup_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_September
),
NegativeTrips AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY tpep_pickup_datetime) AS NegID,
        *
    FROM AllTrips 
    WHERE total_amount < 0
),
PositiveTrips AS (
    SELECT * FROM AllTrips WHERE total_amount > 0
)
SELECT 
    COUNT(DISTINCT n.NegID) AS TotalNegativeTrips,
    COUNT(DISTINCT CASE WHEN p.total_amount IS NOT NULL THEN n.NegID END) AS MatchedReversalPairs,
    CAST(COUNT(DISTINCT CASE WHEN p.total_amount IS NOT NULL THEN n.NegID END) * 100.0 / NULLIF(COUNT(DISTINCT n.NegID), 0) AS DECIMAL(10, 2)) AS ConfirmedReversal_Percent
FROM NegativeTrips n
LEFT JOIN PositiveTrips p
    ON n.SourceMonth = p.SourceMonth
   AND n.PULocationID = p.PULocationID
   AND n.DOLocationID = p.DOLocationID
   AND n.trip_distance = p.trip_distance
   AND n.fare_amount = -p.fare_amount
   AND n.total_amount = -p.total_amount
   AND ABS(DATEDIFF(MINUTE, p.tpep_pickup_datetime, n.tpep_pickup_datetime)) <= 120;