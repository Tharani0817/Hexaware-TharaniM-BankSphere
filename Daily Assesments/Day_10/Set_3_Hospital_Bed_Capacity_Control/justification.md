# Set 3 – Written Justification

## Why use a trigger for bed-capacity enforcement?

The capacity rule depends on the number of currently admitted patients in a ward compared with that ward's capacity. The trigger checks the affected data after an INSERT or UPDATE and raises a meaningful error if occupancy exceeds capacity. Because the error is raised inside the DML transaction, the statement is rolled back.

## When a constraint is better

A `CHECK` constraint is preferable for a simple rule that can be evaluated from the row being inserted or updated, such as `BedCapacity >= 0` or an allowed admission-status value. A normal CHECK constraint cannot conveniently enforce a cross-row aggregate such as “number of admitted patients in this ward must not exceed capacity.”

## When a stored procedure is better

A stored procedure is preferable when all writes can be required to go through a controlled database API. It can lock the ward row, count occupied beds, validate capacity and insert the admission in one transaction. This makes the workflow explicit and can make concurrency handling easier to reason about. However, direct table writes must be restricted or they could bypass the procedure.

## Multi-row insert behaviour

SQL Server triggers fire once per statement, not once per row. The `inserted` logical table may contain multiple rows. The capacity trigger checks the resulting occupancy for all wards after the statement. If any ward would exceed capacity, `THROW` rejects the statement, and all rows in that INSERT statement are rolled back. The audit trigger's rows are also rolled back because they are part of the same transaction.

## MongoDB Change Stream

The watcher filters new `ward_alerts` documents where `severity` is `critical`, then prints the ward and timestamp. A Change Stream observes inserted documents; it does not block the insert. It requires a replica set or sharded cluster.
