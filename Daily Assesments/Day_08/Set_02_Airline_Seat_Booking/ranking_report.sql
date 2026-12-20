
-- =====================================================
-- HEXAWARE DAY 08
-- SET 02: AIRLINE RANKING REPORT
-- =====================================================

-- TASK 3: RANK AND DENSE_RANK

SELECT
    flight_id,
    passenger_name,
    fare,

    RANK() OVER
    (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER
    (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS dense_fare_rank

FROM dbo.Bookings
ORDER BY flight_id, fare DESC;
GO

-- =====================================================
-- TASK 4: CTE + RUNNING REVENUE
-- =====================================================

WITH FlightRanking AS
(
    SELECT
        booking_id,
        flight_id,
        passenger_name,
        fare,

        RANK() OVER
        (
            PARTITION BY flight_id
            ORDER BY fare DESC
        ) AS fare_rank,

        DENSE_RANK() OVER
        (
            PARTITION BY flight_id
            ORDER BY fare DESC
        ) AS dense_fare_rank

    FROM dbo.Bookings
)
SELECT
    booking_id,
    flight_id,
    passenger_name,
    fare,
    fare_rank,
    dense_fare_rank,

    SUM(fare) OVER
    (
        PARTITION BY flight_id
        ORDER BY booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_flight_revenue

FROM FlightRanking
ORDER BY flight_id, booking_id;
GO
