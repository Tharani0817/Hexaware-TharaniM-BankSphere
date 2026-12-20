
// =====================================================
// HEXAWARE DAY 06
// SET 03: TELECOM USAGE REPORTING
// MONGODB 8.0
// =====================================================

use("TelecomDB");

// PIPELINE 1: HOURLY USAGE

db.usage_events.aggregate([
    {
        $match: {
            event_time: { $type: "date" },
            data_used_mb: { $type: "number" }
        }
    },
    {
        $group: {
            _id: {
                hour: {
                    $hour: "$event_time"
                }
            },
            total_usage_mb: {
                $sum: "$data_used_mb"
            }
        }
    },
    {
        $sort: {
            "_id.hour": 1
        }
    }
]);

// PIPELINE 2: AVERAGE SESSION LENGTH

db.usage_events.aggregate([
    {
        $match: {
            session_duration_minutes: {
                $type: "number"
            }
        }
    },
    {
        $group: {
            _id: null,
            average_session_minutes: {
                $avg: "$session_duration_minutes"
            }
        }
    }
]);

// PIPELINE 3: BUSIEST CELL TOWER

db.usage_events.aggregate([
    {
        $match: {
            cell_tower: {
                $type: "string"
            }
        }
    },
    {
        $group: {
            _id: "$cell_tower",
            total_events: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            total_events: -1
        }
    },
    {
        $limit: 1
    }
]);
