
# Set 02 – Airline Seat Booking

## Objective

Create a reliable airline reservation system that prevents duplicate seat bookings.

## Task 1 – Atomic Booking

Implemented:
- Seat availability validation.
- Booking insertion.
- Seat status update.
- BEGIN TRANSACTION.
- COMMIT.
- ROLLBACK.
- TRY...CATCH.
- Unique booking constraint.

## Task 2 – Concurrent Bookings

### READ COMMITTED

A transaction holds the update lock during seat validation and modification. Another booking attempting the same seat waits and then finds the seat unavailable.

### SERIALIZABLE

Provides stronger isolation using locks and key-range protection where applicable.

Both should prevent two successful reservations when combined with proper constraints.

### Two-session experiment

Session A:
1. Begin transaction.
2. Lock the seat using UPDLOCK and HOLDLOCK.
3. Insert booking.
4. Wait before committing.

Session B:
1. Attempt to reserve the same seat.
2. Observe blocking.
3. After Session A commits, observe that the seat is unavailable.

Repeat with SERIALIZABLE isolation.

## Task 3 – Ranking

RANK() assigns ranks and skips numbers after ties.

DENSE_RANK() assigns ranks without gaps.

## Task 4 – Running Revenue

A CTE organises the ranking calculation.

SUM() OVER calculates cumulative revenue for each flight.

## Task 5 – MongoDB Transaction

A MongoDB session updates the seat document and inserts the booking document atomically.

## Conclusion

This case study demonstrates concurrency control, seat reservation, window functions and MongoDB transactions.
