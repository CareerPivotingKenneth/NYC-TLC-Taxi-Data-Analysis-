WITH AllTrips AS (
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_February
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_March
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_April
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_May
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_June
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_July
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_August
UNION ALL
SELECT payment_type, fare_amount, total_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee FROM dbo.YellowTaxi_September
)
SELECT 
payment_type,
CASE payment_type
WHEN 1 THEN 'Credit Card'
WHEN 2 THEN 'Cash'
WHEN 3 THEN 'No Charge'
WHEN 4 THEN 'Dispute'
WHEN 5 THEN 'Unknown'
WHEN 6 THEN 'Voided Trip'
ELSE 'Flex Fares'
END AS PaymentDescription,
COUNT(*) AS TotalTrips,
CAST(SUM(CAST(COALESCE(fare_amount, 0) AS DECIMAL(18, 2))) AS DECIMAL(18, 2)) AS SumBaseFare,
CAST(AVG(CAST(COALESCE(fare_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgBaseFare,
CAST(SUM(CAST(COALESCE(total_amount, 0) AS DECIMAL(18, 2))) AS DECIMAL(18, 2)) AS SumTotalAmount,
CAST(AVG(CAST(COALESCE(total_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTotalAmount,
CAST(AVG(CAST(COALESCE(extra, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgExtra,
CAST(AVG(CAST(COALESCE(mta_tax, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgMTATax,    CAST(AVG(CAST(COALESCE(tip_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTipAmount,
CAST(AVG(CAST(COALESCE(tolls_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTollsAmount,
CAST(AVG(CAST(COALESCE(improvement_surcharge, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgImprovementSurcharge,
CAST(AVG(CAST(COALESCE(congestion_surcharge, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCongestionSurcharge,
CAST(AVG(CAST(COALESCE(Airport_fee, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgAirportFee,
CAST(AVG(CAST(COALESCE(cbd_congestion_fee, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgCongestionFee

FROM AllTrips
WHERE fare_amount >= 0 AND total_amount >= 0
GROUP BY payment_type
ORDER BY TotalTrips DESC
