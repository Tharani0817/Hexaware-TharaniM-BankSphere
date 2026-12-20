
-- =====================================================
-- HEXAWARE DAY 08
-- SET 02: AIRLINE SEAT BOOKING
-- SQL SERVER 2025
-- =====================================================

IF OBJECT_ID('dbo.Bookings','U') IS NULL
BEGIN
    CREATE TABLE dbo.Bookings
    (
        booking_id INT IDENTITY(1,1) PRIMARY KEY,
        flight_id INT NOT NULL,
        seat_id INT NOT NULL,
        passenger_name VARCHAR(100) NOT NULL,
        fare DECIMAL(10,2) NOT NULL,
        booking_date DATETIME2 DEFAULT SYSDATETIME(),

        CONSTRAINT UQ_Booking_Flight_Seat
            UNIQUE (flight_id, seat_id)
    );
END;
GO

IF OBJECT_ID('dbo.Seats','U') IS NULL
BEGIN
    CREATE TABLE dbo.Seats
    (
        seat_id INT PRIMARY KEY,
        flight_id INT NOT NULL,
        seat_number VARCHAR(10) NOT NULL,
        seat_status VARCHAR(20) NOT NULL,

        CONSTRAINT UQ_Seat_Flight_Number
            UNIQUE (flight_id, seat_number),

        CONSTRAINT CK_Seat_Status
            CHECK (seat_status IN ('Available','Booked'))
    );
END;
GO

-- SAMPLE SEAT

IF NOT EXISTS
(
    SELECT 1 FROM dbo.Seats
    WHERE seat_id = 501
)
BEGIN
    INSERT INTO dbo.Seats
    VALUES (501, 1001, '12A', 'Available');
END;
GO

-- =====================================================
-- TASK 1: ATOMIC SEAT BOOKING
-- =====================================================

DECLARE
    @SeatID INT = 501,
    @FlightID INT = 1001,
    @PassengerName VARCHAR(100) = 'Arun',
    @Fare DECIMAL(10,2) = 4500;

BEGIN TRY

    BEGIN TRANSACTION;

    -- LOCK SEAT DURING VALIDATION

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.Seats WITH (UPDLOCK, HOLDLOCK)
        WHERE seat_id = @SeatID
        AND flight_id = @FlightID
        AND seat_status = 'Available'
    )
        THROW 51001, 'Seat is unavailable.', 1;

    -- INSERT BOOKING

    INSERT INTO dbo.Bookings
    (
        flight_id,
        seat_id,
        passenger_name,
        fare
    )
    VALUES
    (
        @FlightID,
        @SeatID,
        @PassengerName,
        @Fare
    );

    -- UPDATE SEAT STATUS

    UPDATE dbo.Seats
    SET seat_status = 'Booked'
    WHERE seat_id = @SeatID
    AND flight_id = @FlightID
    AND seat_status = 'Available';

    IF @@ROWCOUNT <> 1
        THROW 51002, 'Seat booking update failed.', 1;

    COMMIT TRANSACTION;

    PRINT 'Seat booked successfully.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();

END CATCH;
GO

-- VERIFY

SELECT * FROM dbo.Seats WHERE seat_id = 501;
SELECT * FROM dbo.Bookings WHERE seat_id = 501;
GO

-- =====================================================
-- TASK 2: CONCURRENT BOOKING DEMONSTRATION
-- =====================================================

-- RUN SESSION A AND SESSION B AS DESCRIBED IN note.md.
-- Both sessions must attempt to book the same seat.
-- Only one booking should succeed.
