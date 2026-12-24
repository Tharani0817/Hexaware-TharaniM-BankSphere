// Set 1: MongoDB Change Stream for product price changes.
// Run against a replica set or sharded cluster in mongosh.
use("hexaware_day10_retail");

const stream = db.products.watch(
  [
    { $match: { operationType: { $in: ["update", "replace"] } } },
    { $match: { "updateDescription.updatedFields.price": { $exists: true } } }
  ],
  { fullDocument: "updateLookup" }
);

print("Watching products for price changes. Press Ctrl+C to stop.");
while (stream.hasNext()) {
  const event = stream.next();
  printjson({
    productId: event.documentKey._id,
    operationType: event.operationType,
    updatedFields: event.updateDescription?.updatedFields,
    currentDocument: event.fullDocument
  });
}
