# Hexaware Python Track – Day 10 Assignment
## Triggers and Change Detection | SQL Server 2025 and MongoDB 8.0

**Topics:** AFTER triggers · INSTEAD OF triggers · `inserted` and `deleted` · Multi-row trigger design · Trigger pitfalls · MongoDB Change Streams

---

## Project structure

```text
Day_10_Triggers_and_Change_Detection/
├── README.md
├── Set_1_Retail_Price_Change_Audit/
│   ├── schema.sql
│   ├── triggers.sql
│   ├── test_evidence.sql
│   ├── watch_changes.js
│   └── pitfalls_note.md
├── Set_2_Bank_Account_Balance_Guard/
│   ├── schema.sql
│   ├── triggers.sql
│   ├── test_evidence.sql
│   ├── watch_alerts.js
│   └── trigger_limits.md
└── Set_3_Hospital_Bed_Capacity_Control/
    ├── schema.sql
    ├── triggers.sql
    ├── test_evidence.sql
    ├── watch_wards.js
    └── justification.md
```

## Execution flow

```text
                 SQL SERVER (SSMS)
                        |
             1. Run schema.sql
                        |
             2. Run triggers.sql
                        |
           3. Run test_evidence.sql
                        |
           4. Inspect audit/log tables
                        |
                        v
                 Save screenshots

                 MONGODB (mongosh)
                        |
          5. Start a replica-set-enabled
             MongoDB deployment
                        |
          6. Insert sample documents
                        |
          7. Run watch_*.js in mongosh
                        |
          8. Insert a test document from
             another mongosh session
```

## Deliverables checklist

| Set | Required task | File |
|---|---|---|
| 1 – Retail | AFTER UPDATE price audit using `inserted` and `deleted` | `triggers.sql` |
| 1 – Retail | INSTEAD OF trigger rejects below-cost price and logs attempt | `triggers.sql` |
| 1 – Retail | Single-row and multi-row update tests | `test_evidence.sql` |
| 1 – Retail | Trigger risks and when application code is better | `pitfalls_note.md` |
| 1 – Retail | MongoDB product price change stream | `watch_changes.js` |
| 2 – Bank | AFTER INSERT/UPDATE/DELETE transaction audit | `triggers.sql` |
| 2 – Bank | INSTEAD OF UPDATE view blocks negative savings balance with THROW | `triggers.sql` |
| 2 – Bank | Five-account batch test with one invalid account | `test_evidence.sql` |
| 2 – Bank | Nested/recursive trigger behaviour and loop prevention | `trigger_limits.md` |
| 2 – Bank | MongoDB fraud-alert insert change stream | `watch_alerts.js` |
| 3 – Hospital | Admission capacity guard | `triggers.sql` |
| 3 – Hospital | AFTER INSERT/UPDATE/DELETE admission audit | `triggers.sql` |
| 3 – Hospital | Multi-row insert capacity test and explanation | `test_evidence.sql` |
| 3 – Hospital | Constraint/stored procedure versus trigger justification | `justification.md` |
| 3 – Hospital | MongoDB critical ward-alert change stream | `watch_wards.js` |

## How to run the SQL files

1. Open SQL Server Management Studio and connect to your SQL Server instance.
2. Select a practice database. Use a separate database for each set, or run only one set at a time because each set has its own tables.
3. Execute that set's `schema.sql`.
4. Execute `triggers.sql`.
5. Execute `test_evidence.sql` in sections. Some sections intentionally cause an error; run those separately so later tests can continue.
6. Inspect the corresponding audit table after each successful test.

## How to run the MongoDB files

1. MongoDB Change Streams require a replica set or a sharded cluster; they do not work on a standalone `mongod`.
2. Connect with `mongosh` to the replica-set deployment and select a database, for example `use hexaware_day10`.
3. Run the relevant `watch_*.js` script in one shell.
4. In a second shell, insert or update a document in the watched collection.
5. The first shell prints matching change events. The watcher remains active until interrupted with `Ctrl+C`.

## Important trigger concepts

| Concept | Explanation |
|---|---|
| `AFTER` trigger | Runs after the triggering DML statement succeeds; it participates in the same transaction. |
| `INSTEAD OF` trigger | Runs instead of the triggering DML statement and must perform the permitted underlying change itself. |
| `inserted` | Logical table containing the new versions of rows for INSERT and UPDATE. |
| `deleted` | Logical table containing the old versions of rows for DELETE and UPDATE. |
| Multi-row safety | A trigger must use set-based joins/queries; never assume `inserted` or `deleted` contains one row. |
| `THROW` | Raises an error. When used in a trigger, it can cause the triggering statement/transaction to fail and roll back. |
| Change Stream | MongoDB feature that reports changes to collections, databases or deployments in near real time. |

## Trigger risks and limits

| Risk | Why it matters | Mitigation |
|---|---|---|
| Hidden business logic | Developers may not realise a write causes extra work. | Document triggers and keep logic small. |
| Cascading/nested triggers | One trigger can modify another table and activate more triggers. | Avoid cyclic writes; use guard conditions and inspect trigger settings. |
| Performance overhead | Trigger work is part of the original transaction. | Keep trigger queries indexed and set-based. |
| Harder debugging | A failure can originate in a trigger rather than the submitted statement. | Use clear errors and test all DML paths. |

## SQL Server versus MongoDB Change Streams

| SQL Server trigger | MongoDB Change Stream |
|---|---|
| Executes T-SQL inside the database transaction. | Streams change-event documents to a client application. |
| Can reject or modify a DML operation. | Observes changes; it does not veto the original write. |
| Uses `inserted` and `deleted` logical tables. | Uses event fields such as `operationType` and `fullDocument`. |
| No replica-set requirement. | Requires a replica set or sharded cluster. |

## Evidence to capture

| Evidence | Suggested screenshot |
|---|---|
| Trigger objects created | SSMS Messages / Object Explorer |
| Audit entries | SELECT output from the audit table |
| Rejected invalid update | Error message and unchanged source data |
| Multi-row handling | Audit rows for all affected records |
| MongoDB Change Stream | mongosh output showing the matching event |

> **Practice assumptions:** The assignment brief does not supply table schemas, so each set includes its own sample schema and data. These are illustrative implementations. Audit tables demonstrate recording of events; a normal SQL audit table is not inherently tamper-proof or immutable. Production systems need restricted permissions and a protected audit-storage strategy.
