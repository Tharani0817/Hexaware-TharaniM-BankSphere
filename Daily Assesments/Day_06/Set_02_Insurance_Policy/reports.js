
// =====================================================
// HEXAWARE DAY 06
// SET 02: INSURANCE POLICY REPORTING
// MONGODB 8.0
// =====================================================

use("InsuranceDB");

// PIPELINE 1: CLAIMS PER STATUS

db.claims_notes.aggregate([
    {
        $group: {
            _id: "$status",
            total_claims: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            total_claims: -1
        }
    }
]);

// PIPELINE 2: AVERAGE SETTLEMENT TIME

db.claims_notes.aggregate([
    {
        $match: {
            claim_date: { $type: "date" },
            settlement_date: { $type: "date" }
        }
    },
    {
        $project: {
            settlement_days: {
                $dateDiff: {
                    startDate: "$claim_date",
                    endDate: "$settlement_date",
                    unit: "day"
                }
            }
        }
    },
    {
        $group: {
            _id: null,
            average_settlement_days: {
                $avg: "$settlement_days"
            }
        }
    }
]);

// PIPELINE 3: TOP THREE DAMAGE CATEGORIES

db.claims_notes.aggregate([
    {
        $match: {
            damage_category: { $type: "string" }
        }
    },
    {
        $group: {
            _id: "$damage_category",
            total_claims: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            total_claims: -1
        }
    },
    {
        $limit: 3
    }
]);
