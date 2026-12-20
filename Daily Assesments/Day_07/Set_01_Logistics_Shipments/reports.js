
// =====================================================
// HEXAWARE DAY 07
// SET 01: LOGISTICS SHIPMENT ANALYSIS
// MONGODB 8.0
// =====================================================

use("LogisticsDB");

// PIPELINE 1: SHIPMENTS WITH DELIVERY EVENTS

db.shipments.aggregate([
    {
        $lookup: {
            from: "delivery_events",
            localField: "_id",
            foreignField: "shipment_id",
            as: "delivery_events"
        }
    },
    {
        $project: {
            shipment_id: "$_id",
            customer_id: 1,
            carrier_id: 1,
            delivery_events: 1
        }
    }
]);

// PIPELINE 2: CUSTOMERS WITH THEIR SHIPMENTS

db.customers.aggregate([
    {
        $lookup: {
            from: "shipments",
            localField: "_id",
            foreignField: "customer_id",
            as: "shipments"
        }
    },
    {
        $project: {
            customer_name: 1,
            shipments: 1
        }
    }
]);

// PIPELINE 3: CARRIERS WITH DELAY STATISTICS

db.carriers.aggregate([
    {
        $lookup: {
            from: "shipments",
            localField: "_id",
            foreignField: "carrier_id",
            as: "shipments"
        }
    },
    {
        $unwind: "$shipments"
    },
    {
        $match: {
            "shipments.delivered_date": {
                $type: "date"
            },
            "shipments.expected_date": {
                $type: "date"
            }
        }
    },
    {
        $project: {
            carrier_name: 1,
            delay_days: {
                $dateDiff: {
                    startDate: "$shipments.expected_date",
                    endDate: "$shipments.delivered_date",
                    unit: "day"
                }
            }
        }
    },
    {
        $group: {
            _id: "$_id",
            carrier_name: {
                $first: "$carrier_name"
            },
            average_delay_days: {
                $avg: "$delay_days"
            }
        }
    },
    {
        $sort: {
            average_delay_days: -1
        }
    }
]);
