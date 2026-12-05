WITH MonthlyTotals AS (
SELECT 1 AS MonthNum, 'January'   AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.[YellowTaxi_January ]
UNION ALL
SELECT 2 AS MonthNum, 'February'  AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_February
UNION ALL
SELECT 3 AS MonthNum, 'March'     AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_March
UNION ALL
SELECT 4 AS MonthNum, 'April'     AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_April
UNION ALL
SELECT 5 AS MonthNum, 'May'       AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_May
UNION ALL
SELECT 6 AS MonthNum, 'June'      AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_June
UNION ALL
SELECT 7 AS MonthNum, 'July'      AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_July
UNION ALL
SELECT 8 AS MonthNum, 'August'    AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_August
UNION ALL    SELECT 9 AS MonthNum, 'September' AS MonthName, COUNT(*) AS TotalTransactions FROM dbo.YellowTaxi_September
)
SELECT 
MonthNum,
MonthName,
TotalTransactions,
LAG(TotalTransactions) OVER (ORDER BY MonthNum ASC) AS PreviousMonthTransactions,
TotalTransactions - LAG(TotalTransactions) OVER (ORDER BY MonthNum ASC) AS DifferenceFromPrevMonth,
CAST(
((TotalTransactions - LAG(TotalTransactions) OVER (ORDER BY MonthNum ASC)) * 100.0) / NULLIF(LAG(TotalTransactions) OVER (ORDER BY MonthNum ASC), 0)
AS DECIMAL(10, 2)) AS MoM_GrowthPercent
FROM MonthlyTotals
ORDER BY MonthNum ASC


