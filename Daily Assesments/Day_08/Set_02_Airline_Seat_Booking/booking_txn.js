
// =====================================================
// HEXAWARE DAY 08
// SET 02: AIRLINE SEAT BOOKING
// MONGODB 8.0
// =====================================================

use("AirlineDB");

const session = db.getMongo().startSession();

const airlineDB = session.getDatabase("AirlineDB");

try {

    session.startTransaction();

    const flightId = 1001;
    const seatId = 501;
    const passengerName = "Arun";
    const fare = 4500;

    // CHECK SEAT AVAILABILITY

    const seat = airlineDB.seats.findOne({
        _id: seatId,
        flight_id: flightId,
        seat_status: "Available"
    });

    if (!seat) {
        throw new Error("Seat is unavailable.");
    }

    // UPDATE SEAT STATUS

    const updateResult = airlineDB.seats.updateOne(
        {
            _id: seatId,
            flight_id: flightId,
            seat_status: "Available"
        },
        {
            $set: {
                seat_status: "Booked"
            }
        }
    );

    if (updateResult.modifiedCount !== 1) {
        throw new Error("Seat reservation failed.");
    }

    // INSERT BOOKING DOCUMENT

    airlineDB.bookings.insertOne({
        flight_id: flightId,
        seat_id: seatId,
        passenger_name: passengerName,
        fare: fare,
        booking_date: new Date()
    });

    session.commitTransaction();

    print("Airline booking completed.");

} catch (error) {

    session.abortTransaction();

    print("Booking failed: " + error.message);

} finally {

    session.endSession();

}
