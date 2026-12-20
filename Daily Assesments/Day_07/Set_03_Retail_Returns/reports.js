
// =====================================================
// HEXAWARE DAY 07
// SET 03: RETAIL RETURNS AND REFUNDS
// MONGODB 8.0
// =====================================================

use("RetailReturnsDB");

// PIPELINE 1: RETURNS WITH CUSTOMER INFORMATION

db.returns.aggregate([
    {
        $lookup: {
            from: "customers",
            localField: "customer_id",
            foreignField: "_id",
            as: "customer"
        }
    },
    {
        $lookup: {
            from: "returns_feedback",
            localField: "_id",
            foreignField: "return_id",
            as: "feedback"
        }
    },
    {
        $project: {
            return_id: "$_id",
            product_id: 1,
            customer: 1,
            feedback: 1
        }
    }
]);

// PIPELINE 2: RETURNS WITH REFUND INFORMATION

db.returns.aggregate([
    {
        $lookup: {
            from: "refunds",
            localField: "_id",
            foreignField: "return_id",
            as: "refund_details"
        }
    },
    {
        $project: {
            return_id: "$_id",
            customer_id: 1,
            product_id: 1,
            refund_details: 1
        }
    }
]);

// PIPELINE 3: FEEDBACK BY RETURN
// WITH AVERAGE CUSTOMER RATING

db.returns_feedback.aggregate([
    {
        $lookup: {
            from: "returns",
            localField: "return_id",
            foreignField: "_id",
            as: "return_details"
        }
    },
    {
        $unwind: "$return_details"
    },
    {
        $group: {
            _id: "$return_details.product_id",
            total_feedback: {
                $sum: 1
            },
            average_rating: {
                $avg: "$rating"
            }
        }
    },
    {
        $sort: {
            average_rating: -1
        }
    }
]);
