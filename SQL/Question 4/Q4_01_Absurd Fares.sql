WITH AllTrips AS (
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.[YellowTaxi_January ]
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_February
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_March
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_April
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_May
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_June
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_July
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_August
    UNION ALL
    SELECT RatecodeID, tpep_pickup_datetime, tpep_dropoff_datetime, trip_distance, fare_amount, total_amount FROM dbo.YellowTaxi_September
),
EvaluatedTrips AS (
    SELECT 
        fare_amount,
        trip_distance,
        DATEDIFF(SECOND, tpep_pickup_datetime, tpep_dropoff_datetime) / 60.0 AS DurationMinutes
    FROM AllTrips
    WHERE RatecodeID = 1
      AND fare_amount > 0
      AND tpep_dropoff_datetime >= tpep_pickup_datetime
)
SELECT 
    COUNT(*) AS StandardRateTripsScanned,
    SUM(CASE 
        WHEN (trip_distance < 1.0 AND DurationMinutes < 5.0 AND fare_amount > 25.00)
          OR (trip_distance > 10.0 AND fare_amount < 15.00)
          OR (DurationMinutes > 45.0 AND DurationMinutes <= 240.0 AND fare_amount < 15.00)
          OR (trip_distance = 0 AND DurationMinutes < 1.0 AND fare_amount > 10.00)
          OR (fare_amount > 300.00)
        THEN 1 ELSE 0 
    END) AS TotalAbsurdFareTrips,
    SUM(CASE WHEN trip_distance < 1.0 AND DurationMinutes < 5.0 AND fare_amount > 25.00 THEN 1 ELSE 0 END) AS ShortRide_HighFare,
    SUM(CASE WHEN trip_distance > 10.0 AND fare_amount < 15.00 THEN 1 ELSE 0 END) AS LongDistance_LowFare,
    SUM(CASE WHEN DurationMinutes > 45.0 AND DurationMinutes <= 240.0 AND fare_amount < 15.00 THEN 1 ELSE 0 END) AS LongDuration_LowFare,
    SUM(CASE WHEN trip_distance = 0 AND DurationMinutes < 1.0 AND fare_amount > 10.00 THEN 1 ELSE 0 END) AS ZeroDistance_HighFare,
    SUM(CASE WHEN fare_amount > 300.00 THEN 1 ELSE 0 END) AS ExtremeFare_Over_300
FROM EvaluatedTrips;