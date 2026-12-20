
// =====================================================
// HEXAWARE DAY 07
// SET 02: BANK LOAN PORTFOLIO
// MONGODB 8.0
// =====================================================

use("BankLoansDB");

// PIPELINE 1: LOANS WITH CUSTOMER INFORMATION

db.loans.aggregate([
    {
        $lookup: {
            from: "customers",
            localField: "customer_id",
            foreignField: "_id",
            as: "customer"
        }
    },
    {
        $unwind: "$customer"
    },
    {
        $project: {
            loan_id: "$_id",
            loan_amount: 1,
            customer_name: "$customer.customer_name"
        }
    }
]);

// PIPELINE 2: LOANS WITH ALL REPAYMENTS

db.loans.aggregate([
    {
        $lookup: {
            from: "repayments",
            localField: "_id",
            foreignField: "loan_id",
            as: "repayments"
        }
    },
    {
        $project: {
            loan_id: "$_id",
            loan_amount: 1,
            repayments: 1
        }
    }
]);

// PIPELINE 3: LAST REPAYMENT FOR EACH LOAN

db.loans.aggregate([
    {
        $lookup: {
            from: "repayments",
            let: {
                currentLoanId: "$_id"
            },
            pipeline: [
                {
                    $match: {
                        $expr: {
                            $eq: [
                                "$loan_id",
                                "$$currentLoanId"
                            ]
                        }
                    }
                },
                {
                    $sort: {
                        repayment_date: -1
                    }
                },
                {
                    $limit: 1
                }
            ],
            as: "last_repayment"
        }
    },
    {
        $project: {
            loan_id: "$_id",
            loan_amount: 1,
            last_repayment: 1
        }
    }
]);
