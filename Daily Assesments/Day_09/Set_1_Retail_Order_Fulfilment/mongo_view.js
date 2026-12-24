// Set 1: Run in mongosh after selecting the target database.
// Sample source documents (run once if the collection is empty):
db.orders.insertMany([
  { orderId: 1001, status: "Pending", customerId: 1 },
  { orderId: 1002, status: "Shipped", customerId: 2 },
  { orderId: 1003, status: "Pending", customerId: 1 },
  { orderId: 1004, status: "Delivered", customerId: 2 }
]);

// MongoDB views are read-only and are based on an aggregation pipeline.
db.createView("vw_order_status_counts", "orders", [
  { $group: { _id: "$status", orderCount: { $sum: 1 } } },
  { $project: { _id: 0, orderStatus: "$_id", orderCount: 1 } },
  { $sort: { orderStatus: 1 } }
]);

db.vw_order_status_counts.find();
