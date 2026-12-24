// Set 2: Run in mongosh. Sample communications collection.
db.customerCommunications.insertMany([
  { communicationId: 1, customerId: 1, type: "Complaint", status: "Unresolved", message: "Delayed response" },
  { communicationId: 2, customerId: 2, type: "Complaint", status: "Resolved", message: "Issue fixed" },
  { communicationId: 3, customerId: 1, type: "Complaint", status: "Unresolved", message: "Billing concern" },
  { communicationId: 4, customerId: 2, type: "Query", status: "Unresolved", message: "Policy details" }
]);

db.createView("vw_unresolved_complaints", "customerCommunications", [
  { $match: { type: "Complaint", status: "Unresolved" } },
  { $project: { _id: 0, communicationId: 1, customerId: 1, message: 1, status: 1 } }
]);

db.vw_unresolved_complaints.find();
