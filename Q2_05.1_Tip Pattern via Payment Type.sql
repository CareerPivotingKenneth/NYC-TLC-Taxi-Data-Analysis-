WITH AllTrips AS (
SELECT payment_type, tip_amount, total_amount FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_February
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_March
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_April
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_May
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_June
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_July
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_August
UNION ALL
SELECT payment_type, tip_amount, total_amount FROM dbo.YellowTaxi_September
)
SELECT 
payment_type,
CASE payment_type
WHEN 1 THEN 'Credit Card'
WHEN 2 THEN 'Cash'
WHEN 3 THEN 'No Charge'
WHEN 4 THEN 'Dispute'
WHEN 5 THEN 'Unknown'
ELSE 'Flex Fares'
END AS PaymentDescription,
COUNT(*) AS TotalTrips,
CAST(AVG(CAST(COALESCE(tip_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTipDollars,
CAST(SUM(COALESCE(tip_amount, 0)) * 100.0 / NULLIF(SUM(total_amount), 0) AS DECIMAL(10, 2)) AS TipShareOfTotalPercent
FROM AllTrips
WHERE total_amount > 0
GROUP BY payment_type
ORDER BY TotalTrips DESC

