WITH AllTrips AS (
    SELECT mta_tax, improvement_surcharge FROM dbo.[YellowTaxi_January ]
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_February
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_March
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_April
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_May
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_June
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_July
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_August
    UNION ALL
    SELECT mta_tax, improvement_surcharge FROM dbo.YellowTaxi_September
)
SELECT 
    COUNT(*) AS TotalTripsScanned,
    SUM(CASE WHEN mta_tax <> 0.50 THEN 1 ELSE 0 END) AS MtaTax_Improper,
    SUM(CASE WHEN improvement_surcharge <> 1.00 THEN 1 ELSE 0 END) AS ImprovementSurcharge_Improper,
    SUM(CASE WHEN mta_tax <> 0.50 AND improvement_surcharge <> 1.00 THEN 1 ELSE 0 END) AS Both_Improper,
    SUM(CASE WHEN mta_tax <> 0.50 OR improvement_surcharge <> 1.00 THEN 1 ELSE 0 END) AS Either_Improper_Count,
    CAST(SUM(CASE WHEN mta_tax <> 0.5 AND improvement_surcharge <> 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10, 4)) AS Both_Improper_Percent,
    CAST(SUM(CASE WHEN mta_tax <> 0.50 OR improvement_surcharge <> 1.00 THEN 1 ELSE 0 END) * 100.0/COUNT (*) AS DECIMAL (10, 4)) AS Either_Improper_Percent
FROM AllTrips
