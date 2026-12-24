# Set 1 – Trigger Pitfalls Note

## Two risks of using triggers

| Risk | Description | Example |
|---|---|---|
| Hidden logic | The application may execute an UPDATE without knowing that a trigger also writes to audit tables or performs validation. This makes behaviour harder to discover and debug. | A product update silently inserts a price-audit row. |
| Cascading / nested execution | A trigger can update another table whose trigger then runs. Poorly designed dependencies can create long chains, recursion or loops. | Updating a product causes an audit trigger to update another monitored table. |

## When application code is better

Application code is often better when the rule requires external service calls, user interaction, complex orchestration, or a workflow that should be visible and testable in the application layer. For example, sending a price-change approval request to a manager is better handled by application/service code than by a database trigger.

## MongoDB Change Stream versus SQL Server trigger

- A SQL Server trigger executes T-SQL as part of the database write transaction and can reject the write.
- A MongoDB Change Stream sends change events to a client after changes occur; it observes changes and cannot reject the original write.
- MongoDB Change Streams require a replica set or sharded cluster. A standalone MongoDB server is insufficient.
- The sample watcher filters update/replace events where the `price` field changed.

## Implementation detail: retaining rejected-attempt logs

The INSTEAD OF trigger records invalid prices and skips those rows. It does not `THROW` after writing the rejection log, because a `THROW` would roll back the trigger's log insert as part of the same transaction. This design preserves the rejected-attempt record while ensuring the below-cost price is never applied. In a mixed batch, valid rows can proceed while invalid rows are logged and skipped.
