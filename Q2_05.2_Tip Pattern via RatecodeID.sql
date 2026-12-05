WITH CreditCardandFlexFareTrips AS (
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.[YellowTaxi_January ] WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_February WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_March WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_April WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_May WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_June WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_July WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_August WHERE payment_type In ('1','0')
UNION ALL
SELECT RatecodeID, tip_amount, fare_amount, total_amount FROM dbo.YellowTaxi_September WHERE payment_type In ('1','0')
)
SELECT 
RatecodeID,
CASE RatecodeID
WHEN 1 THEN 'Standard Rate'
WHEN 2 THEN 'JFK Airport'
WHEN 3 THEN 'Newark Airport'
WHEN 4 THEN 'Nassau or Westchester'
WHEN 5 THEN 'Negotiated Fare'
WHEN 6 THEN 'Group Ride'
ELSE 'Null/Others'
END AS RateDescription,
COUNT(*) AS CreditCardTrips,
CAST(AVG(CAST(COALESCE(tip_amount, 0) AS DECIMAL(18, 4))) AS DECIMAL(10, 2)) AS AvgTipDollars,
CAST(SUM(COALESCE(tip_amount, 0)) * 100.0 / NULLIF(SUM(fare_amount), 0) AS DECIMAL(10, 2)) AS TipPercentOfBaseFare
FROM CreditCardandFlexFareTrips
WHERE fare_amount > 0 AND total_amount > 0
GROUP BY RatecodeID
ORDER BY CreditCardTrips DESC

