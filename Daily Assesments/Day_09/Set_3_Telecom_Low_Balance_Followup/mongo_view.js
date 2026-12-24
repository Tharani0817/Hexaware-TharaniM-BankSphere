// Set 3: Run in mongosh. Sample notification-log collection.
db.notificationLog.insertMany([
  { subscriberId: 301, message: "Low balance", isRead: false },
  { subscriberId: 301, message: "Recharge reminder", isRead: true },
  { subscriberId: 303, message: "Low balance", isRead: false },
  { subscriberId: 303, message: "Offer alert", isRead: false },
  { subscriberId: 304, message: "Recharge reminder", isRead: true }
]);

db.createView("vw_unread_notification_count", "notificationLog", [
  { $match: { isRead: false } },
  { $group: { _id: "$subscriberId", unreadCount: { $sum: 1 } } },
  { $project: { _id: 0, subscriberId: "$_id", unreadCount: 1 } },
  { $sort: { subscriberId: 1 } }
]);

db.vw_unread_notification_count.find();
