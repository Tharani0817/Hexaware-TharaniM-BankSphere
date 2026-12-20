
// =====================================================
// HEXAWARE DAY 05
// SET 02: BANK CUSTOMER ACTIVITY
// TASK 5: MONGODB 8.0
// =====================================================

// Select database

use("BankAccountsDB");

// Remove old collection when rerunning the complete script

db.customer_activity.drop();

// CREATE CAPPED COLLECTION

db.createCollection("customer_activity", {
    capped: true,
    size: 1048576,
    max: 1000
});

// INSERT 20 CUSTOMER ACTIVITY DOCUMENTS

db.customer_activity.insertMany([
    {
        customer_id: 1,
        event_type: "login",
        device: "Mobile",
        location: "Coimbatore",
        event_time: ISODate("2026-12-01T08:00:00Z")
    },
    {
        customer_id: 1,
        event_type: "logout",
        device: "Mobile",
        location: "Coimbatore",
        event_time: ISODate("2026-12-01T08:30:00Z")
    },
    {
        customer_id: 1,
        event_type: "login",
        device: "Laptop",
        location: "Coimbatore",
        event_time: ISODate("2026-12-02T09:00:00Z")
    },
    {
        customer_id: 1,
        event_type: "login",
        device: "Mobile",
        location: "Chennai",
        event_time: ISODate("2026-12-03T10:00:00Z")
    },
    {
        customer_id: 1,
        event_type: "transfer",
        device: "Mobile",
        location: "Chennai",
        event_time: ISODate("2026-12-03T10:15:00Z")
    },
    {
        customer_id: 1,
        event_type: "login",
        device: "Laptop",
        location: "Chennai",
        event_time: ISODate("2026-12-04T11:00:00Z")
    },
    {
        customer_id: 1,
        event_type: "login",
        device: "Mobile",
        location: "Coimbatore",
        event_time: ISODate("2026-12-05T08:30:00Z")
    },
    {
        customer_id: 2,
        event_type: "login",
        device: "Mobile",
        location: "Chennai",
        event_time: ISODate("2026-12-01T07:00:00Z")
    },
    {
        customer_id: 2,
        event_type: "logout",
        device: "Mobile",
        location: "Chennai",
        event_time: ISODate("2026-12-01T07:30:00Z")
    },
    {
        customer_id: 2,
        event_type: "login",
        device: "Laptop",
        location: "Chennai",
        event_time: ISODate("2026-12-02T09:30:00Z")
    },
    {
        customer_id: 3,
        event_type: "login",
        device: "Mobile",
        location: "Bangalore",
        event_time: ISODate("2026-12-02T08:00:00Z")
    },
    {
        customer_id: 3,
        event_type: "transfer",
        device: "Mobile",
        location: "Bangalore",
        event_time: ISODate("2026-12-02T08:15:00Z")
    },
    {
        customer_id: 4,
        event_type: "login",
        device: "Laptop",
        location: "Madurai",
        event_time: ISODate("2026-12-03T09:00:00Z")
    },
    {
        customer_id: 4,
        event_type: "login",
        device: "Mobile",
        location: "Madurai",
        event_time: ISODate("2026-12-04T09:00:00Z")
    },
    {
        customer_id: 5,
        event_type: "login",
        device: "Mobile",
        location: "Trichy",
        event_time: ISODate("2026-12-05T10:00:00Z")
    },
    {
        customer_id: 5,
        event_type: "logout",
        device: "Mobile",
        location: "Trichy",
        event_time: ISODate("2026-12-05T10:30:00Z")
    },
    {
        customer_id: 6,
        event_type: "login",
        device: "Laptop",
        location: "Salem",
        event_time: ISODate("2026-12-06T08:00:00Z")
    },
    {
        customer_id: 7,
        event_type: "login",
        device: "Mobile",
        location: "Erode",
        event_time: ISODate("2026-12-07T08:30:00Z")
    },
    {
        customer_id: 8,
        event_type: "login",
        device: "Laptop",
        location: "Kochi",
        event_time: ISODate("2026-12-08T09:00:00Z")
    },
    {
        customer_id: 9,
        event_type: "login",
        device: "Mobile",
        location: "Mumbai",
        event_time: ISODate("2026-12-09T10:00:00Z")
    }
]);

// DISPLAY ALL ACTIVITY DOCUMENTS

db.customer_activity.find();

// LAST FIVE LOGIN EVENTS FOR CUSTOMER 1

db.customer_activity.find({
    customer_id: 1,
    event_type: "login"
})
.sort({
    event_time: -1
})
.limit(5);
