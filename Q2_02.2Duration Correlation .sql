WITH AllTrips AS (
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_February
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_March
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_April
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_May
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_June
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_July
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_August
UNION ALL
SELECT tpep_pickup_datetime, tpep_dropoff_datetime, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_September
),
BucketedTrips AS (
SELECT 
CASE 
WHEN DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) <= 300 THEN 0
ELSE (DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) - 1) / 300
END AS BucketIndex,
fare_amount,
extra,
mta_tax,
tip_amount,
tolls_amount,
improvement_surcharge,
congestion_surcharge,
Airport_fee,
cbd_congestion_fee,
total_amount
FROM AllTrips
WHERE DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) BETWEEN 1 AND 14400
AND fare_amount > 0
AND total_amount > 0
)
SELECT 
BucketIndex,
CASE 
WHEN BucketIndex = 0 THEN '0 - 5 mins'
ELSE CAST((BucketIndex * 5) + 1 AS VARCHAR(10)) + ' - ' + CAST((BucketIndex + 1) * 5 AS VARCHAR(10)) + ' mins'
END AS DurationGroup,
COUNT(*) AS TotalTrips,
CAST(AVG(CAST(COALESCE(fare_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgBaseFare,
CAST(AVG(CAST(COALESCE(extra, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgExtra,
CAST(AVG(CAST(COALESCE(mta_tax, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgMtaTax,
CAST(AVG(CAST(COALESCE(tip_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTipAmount,
CAST(AVG(CAST(COALESCE(tolls_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTollsAmount,
CAST(AVG(CAST(COALESCE(improvement_surcharge, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgImprovementSurcharge,
CAST(AVG(CAST(COALESCE(congestion_surcharge, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCongestionSurcharge,
CAST(AVG(CAST(COALESCE(Airport_fee, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgAirportFee,
CAST(AVG(CAST(COALESCE(cbd_congestion_fee, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCbdCongestionFee,
CAST(AVG(CAST(COALESCE(total_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTotalAmount
FROM BucketedTrips
GROUP BY BucketIndex
ORDER BY BucketIndex ASC

