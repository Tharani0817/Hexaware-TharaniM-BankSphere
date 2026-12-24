// Set 2: React to every INSERT in fraud_alerts.
// Run in mongosh connected to a replica set or sharded cluster.
use("hexaware_day10_bank");

const stream = db.fraud_alerts.watch([
  { $match: { operationType: "insert" } }
]);

print("Watching for new fraud alerts. Press Ctrl+C to stop.");
while (stream.hasNext()) {
  const event = stream.next();
  print("NEW FRAUD ALERT:");
  printjson(event.fullDocument);
}
