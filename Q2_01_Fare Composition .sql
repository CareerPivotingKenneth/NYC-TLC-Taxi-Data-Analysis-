WITH AllFares AS (
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_February
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_March
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_April
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_May
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_June
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_July
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_August
UNION ALL
SELECT fare_amount, extra, mta_tax, tip_amount, tolls_amount, improvement_surcharge, congestion_surcharge, Airport_fee, cbd_congestion_fee, total_amount FROM dbo.YellowTaxi_September
),
Totals AS (
SELECT 
COUNT(*) AS ValidTrips,
SUM(CAST(COALESCE(fare_amount, 0) AS DECIMAL(18, 4))) AS SumFare,
SUM(CAST(COALESCE(extra, 0) AS DECIMAL(18, 4))) AS SumExtra,
SUM(CAST(COALESCE(mta_tax, 0) AS DECIMAL(18, 4))) AS SumMtaTax,
SUM(CAST(COALESCE(tip_amount, 0) AS DECIMAL(18, 4))) AS SumTip,
SUM(CAST(COALESCE(tolls_amount, 0) AS DECIMAL(18, 4))) AS SumTolls,
SUM(CAST(COALESCE(improvement_surcharge, 0) AS DECIMAL(18, 4))) AS SumImprovement,
SUM(CAST(COALESCE(congestion_surcharge, 0) AS DECIMAL(18, 4))) AS SumCongestion,
SUM(CAST(COALESCE(Airport_fee, 0) AS DECIMAL(18, 4))) AS SumAirport,
SUM(CAST(COALESCE(cbd_congestion_fee, 0) AS DECIMAL(18, 4))) AS SumCbdCongestion,
SUM(CAST(total_amount AS DECIMAL(18, 4))) AS SumTotalAmount
FROM AllFares
WHERE total_amount > 0 
AND fare_amount >= 0
)
SELECT 
v.Component,
CAST(v.ComponentSum / t.ValidTrips AS DECIMAL(10, 2)) AS AvgAmountDollars,
CAST((v.ComponentSum * 100.0) / NULLIF(t.SumTotalAmount, 0) AS DECIMAL(10, 2)) AS ShareOfTotalPercent
FROM Totals t
CROSS APPLY (VALUES 
('Base Fare (fare_amount)',          t.SumFare),
('Tip Amount (tip_amount)',          t.SumTip),
('Congestion Surcharge',             t.SumCongestion),
('Tolls Amount',                     t.SumTolls),
('Extra Charges',                    t.SumExtra),
('Improvement Surcharge',            t.SumImprovement),
('CBD Congestion Fee',               t.SumCbdCongestion),
('MTA Tax',                          t.SumMtaTax),
('Airport Fee',                      t.SumAirport),
('TOTAL AMOUNT',                     t.SumTotalAmount)
) v(Component, ComponentSum)
ORDER BY 
CASE WHEN v.Component = 'TOTAL AMOUNT' THEN 2 ELSE 1 END, v.ComponentSum DESC;
