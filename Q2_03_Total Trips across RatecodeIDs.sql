WITH AllTrips AS (
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_February
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_March
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_April
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_May
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_June
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_July
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_August
UNION ALL
SELECT RatecodeID, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_September
)
SELECT 
COALESCE(CAST(RatecodeID AS VARCHAR(10)), 'NULL') AS RateCode,
CASE RatecodeID
WHEN 1 THEN 'Standard Rate'
WHEN 2 THEN 'JFK Airport'
WHEN 3 THEN 'Newark Airport'
WHEN 4 THEN 'Nassau or Westchester'
WHEN 5 THEN 'Negotiated Fare'
WHEN 6 THEN 'Group Ride'
WHEN 99 THEN 'Null / Unknown (99)'
ELSE 'Null/Others'
END AS RateDescription,
COUNT(*) AS TotalTrips,
CAST(AVG(CAST(fare_amount AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgBaseFare,
CAST(AVG(CAST(total_amount AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTotalFare,
CAST(AVG(CAST(extra AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgExtra,
CAST(AVG(CAST(mta_tax AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgMTATax,
CAST(AVG(CAST(tip_amount AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTipAmount,
CAST(AVG(CAST(tolls_amount AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTollAmount,
CAST(AVG(CAST(improvement_surcharge AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgImprovementSurcharge,
CAST(AVG(CAST(congestion_surcharge AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCongestionSurcharge,
CAST(AVG(CAST(Airport_fee AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgAirportFee,
CAST(AVG(CAST(cbd_congestion_fee AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCongestionFee,
CAST(SUM(CAST(fare_amount AS DECIMAL(18, 2))) AS DECIMAL(18, 2)) AS TotalBaseFares,
CAST(SUM(CAST(total_amount AS DECIMAL(18, 2))) AS DECIMAL(18, 2)) AS TotalFaresCollected
FROM AllTrips
WHERE fare_amount >= 0 AND total_amount >= 0
GROUP BY RatecodeID
ORDER BY TotalTrips DESC
