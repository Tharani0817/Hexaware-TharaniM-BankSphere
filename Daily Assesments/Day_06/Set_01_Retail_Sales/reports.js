
// =====================================================
// HEXAWARE DAY 06
// SET 01: RETAIL SALES REPORTING
// MONGODB 8.0
// =====================================================

use("RetailSalesDB");

// PIPELINE 1: MONTH-WISE SALES

db.orders.aggregate([
    {
        $unwind: "$items"
    },
    {
        $group: {
            _id: {
                year: { $year: "$order_date" },
                month: { $month: "$order_date" }
            },
            monthly_sales: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.unit_price"
                    ]
                }
            }
        }
    },
    {
        $sort: {
            "_id.year": 1,
            "_id.month": 1
        }
    }
]);

// PIPELINE 2: TOP PRODUCTS BY REVENUE

db.orders.aggregate([
    {
        $unwind: "$items"
    },
    {
        $group: {
            _id: "$items.product_id",
            product_name: {
                $first: "$items.product_name"
            },
            revenue: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.unit_price"
                    ]
                }
            }
        }
    },
    {
        $sort: {
            revenue: -1
        }
    },
    {
        $limit: 5
    }
]);

// PIPELINE 3: AVERAGE BASKET VALUE PER CITY

db.orders.aggregate([
    {
        $unwind: "$items"
    },
    {
        $group: {
            _id: "$_id",
            city: { $first: "$city" },
            basket_value: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.unit_price"
                    ]
                }
            }
        }
    },
    {
        $group: {
            _id: "$city",
            average_basket_value: {
                $avg: "$basket_value"
            }
        }
    },
    {
        $sort: {
            average_basket_value: -1
        }
    }
]);
