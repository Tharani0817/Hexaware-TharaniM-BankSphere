# Set 2 – Trigger Limits and Nested / Recursive Triggers

## Nested and recursive triggers

| Term | Meaning |
|---|---|
| Nested trigger | A trigger performs DML on another table, causing a trigger on that table to execute. |
| Recursive trigger | A trigger causes itself to execute again, directly or indirectly, through another write. |
| Trigger chain | A sequence of trigger executions caused by related DML operations. |

## How to inspect and control

- Server-level `nested triggers` configuration controls nested trigger execution.
- Database option `RECURSIVE_TRIGGERS` controls direct recursive firing of AFTER triggers.
- `TRIGGER_NESTLEVEL()` can be used inside a trigger to inspect the current nesting depth.
- Prefer avoiding circular trigger dependencies. Add predicates so a trigger only responds to meaningful changes, and update only when values actually differ.
- Do not rely on disabling triggers as the normal way to enforce business rules; it can create unlogged or invalid data.

Example inspection queries are included at the bottom of `test_evidence.sql`.

## Trigger limits

1. Trigger execution adds work to the original transaction and can slow writes.
2. Errors raised by a trigger can roll back the statement.
3. Hidden trigger logic makes debugging and ownership harder.
4. Trigger chains can create locking, deadlocks and recursion problems.
5. SQL Server triggers are statement-level: `inserted` and `deleted` can contain multiple rows. Code must be set-based.

## Change Stream note

The MongoDB watcher filters for `operationType: "insert"` and prints `fullDocument`. Change Streams require a replica set or sharded cluster and observe changes asynchronously from the client; unlike a SQL Server trigger, they do not prevent the write.
