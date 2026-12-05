WITH AllTrips AS (
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_February
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_March
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_April
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_May
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_June
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_July
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_August
UNION ALL
SELECT trip_distance, fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_September
),
BucketedTrips AS (
SELECT 
CASE 
WHEN trip_distance <= 10.0 THEN CAST(FLOOR((trip_distance - 0.0001) * 2) AS INT)
WHEN trip_distance <= 15.0 THEN 20
WHEN trip_distance <= 20.0 THEN 21
WHEN trip_distance <= 30.0 THEN 22
ELSE 23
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
WHERE trip_distance > 0 
AND trip_distance <= 100
AND fare_amount > 0
AND total_amount > 0
)
SELECT 
BucketIndex,
CASE 
WHEN BucketIndex < 20 THEN 
CAST(CAST(BucketIndex * 0.5 AS DECIMAL(4, 1)) AS VARCHAR(10)) + ' - ' + 
CAST(CAST((BucketIndex + 1) * 0.5 AS DECIMAL(4, 1)) AS VARCHAR(10)) + ' miles'
WHEN BucketIndex = 20 THEN '10.1 - 15.0 miles'
WHEN BucketIndex = 21 THEN '15.1 - 20.0 miles (JFK Airport range)'
WHEN BucketIndex = 22 THEN '20.1 - 30.0 miles'
ELSE '30.1 - 100.0 miles'
END AS DistanceGroup,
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
