
// =====================================================
// HEXAWARE DAY 08
// SET 03: RETAIL INVENTORY RESERVATION
// MONGODB 8.0
// =====================================================

use("RetailInventoryDB");

// SINGLE-DOCUMENT ATOMIC STOCK UPDATE

const productId = 101;
const requestedQuantity = 2;

// ATOMIC CONDITIONAL UPDATE

const result = db.products.updateOne(
    {
        _id: productId,
        stock_quantity: {
            $gte: requestedQuantity
        }
    },
    {
        $inc: {
            stock_quantity: -requestedQuantity
        }
    }
);

if (result.modifiedCount === 1) {

    print("Stock successfully reserved.");

} else {

    print("Reservation failed: insufficient stock or product unavailable.");

}

// VERIFY UPDATED PRODUCT

db.products.findOne({
    _id: productId
});
