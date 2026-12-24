// Set 3: Watch for new critical ward alerts.
// Run in mongosh connected to a replica set or sharded cluster.
use("hexaware_day10_hospital");

const stream = db.ward_alerts.watch([
  { $match: {
      operationType: "insert",
      "fullDocument.severity": "critical"
  } }
]);

print("Watching for critical ward alerts. Press Ctrl+C to stop.");
while (stream.hasNext()) {
  const event = stream.next();
  printjson({
    ward: event.fullDocument.ward,
    time: event.fullDocument.createdAt,
    alert: event.fullDocument
  });
}
