WITH AllTrips AS (
    SELECT 'January'   AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.[YellowTaxi_January ]
    UNION ALL
    SELECT 'February'  AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_February
    UNION ALL
    SELECT 'March'     AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_March
    UNION ALL
    SELECT 'April'     AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_April
    UNION ALL
    SELECT 'May'       AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_May
    UNION ALL
    SELECT 'June'      AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_June
    UNION ALL
    SELECT 'July'      AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_July
    UNION ALL
    SELECT 'August'    AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_August
    UNION ALL
    SELECT 'September' AS SourceMonth, tpep_pickup_datetime, tpep_dropoff_datetime, PULocationID, DOLocationID, trip_distance, fare_amount, mta_tax, congestion_surcharge, total_amount, payment_type FROM dbo.YellowTaxi_September
),
NegativeTrips AS (
    SELECT * FROM AllTrips WHERE total_amount < 0
),
PositiveTrips AS (
    SELECT * FROM AllTrips WHERE total_amount > 0
)
SELECT TOP 1000
    n.SourceMonth,
    n.PULocationID,
    n.DOLocationID,
    n.trip_distance,
    p.tpep_pickup_datetime AS Original_Pickup,
    n.tpep_pickup_datetime AS Reversal_Pickup,
    p.payment_type AS Original_PayType,
    n.payment_type AS Reversal_PayType,
    p.fare_amount AS Original_BaseFare,
    n.fare_amount AS Reversal_BaseFare,
    p.total_amount AS Original_Total,
    n.total_amount AS Reversal_Total,
    (p.total_amount + n.total_amount) AS NetBalanceAfterReversal
FROM NegativeTrips n
INNER JOIN PositiveTrips p
    ON n.SourceMonth = p.SourceMonth
   AND n.PULocationID = p.PULocationID
   AND n.DOLocationID = p.DOLocationID
   AND n.trip_distance = p.trip_distance
   AND n.fare_amount = -p.fare_amount
   AND n.total_amount = -p.total_amount
   AND ABS(DATEDIFF(MINUTE, p.tpep_pickup_datetime, n.tpep_pickup_datetime)) <= 120
ORDER BY 
    SourceMonth ASC;