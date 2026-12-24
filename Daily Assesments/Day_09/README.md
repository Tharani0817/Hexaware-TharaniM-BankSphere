# Hexaware Python Track – Day 9 Assignment
## SQL Server 2025 and MongoDB 8.0

**Topics:** Views | Stored Procedures | Scalar and Table-Valued Functions | Cursors | Set-based SQL | MongoDB Views

---

## Project structure

```text
Day_09_SQL_Server_MongoDB/
├── README.md
├── Set_1_Retail_Order_Fulfilment/
│   ├── schema.sql
│   ├── views.sql
│   ├── procedures.sql
│   ├── cursor.sql
│   └── mongo_view.js
├── Set_2_Insurance_Premium_Processing/
│   ├── schema.sql
│   ├── views.sql
│   ├── procedures.sql
│   ├── cursor.sql
│   └── mongo_view.js
└── Set_3_Telecom_Low_Balance_Followup/
    ├── schema.sql
    ├── views.sql
    ├── procedures.sql
    ├── cursor.sql
    └── mongo_view.js
```

## Execution flow

```text
                 SQL SERVER (SSMS)
                        |
             1. Run schema.sql
                        |
             2. Run views.sql
                        |
           3. Run procedures.sql
                        |
              4. Run cursor.sql
                        |
          5. Execute test SELECTs
                        |
                        v
                Verify SQL output

                MONGODB (mongosh)
                        |
             6. Open mongo_view.js
                        |
              7. Run the script
                        |
          8. Query the created view
```

## File guide

| File | Purpose |
|---|---|
| `schema.sql` | Creates the database tables and inserts sample records used by the tasks. |
| `views.sql` | Creates views to expose only the required information. |
| `procedures.sql` | Creates stored procedures with parameters, validation and transactions. |
| `cursor.sql` | Demonstrates cursor-based processing and its set-based alternative. |
| `mongo_view.js` | Creates and queries a MongoDB view using `db.createView()`. |

## Set-wise task checklist

| Set | Task | Implementation |
|---|---|---|
| 1 – Retail | Order summary and low-stock views | `views.sql` |
| 1 – Retail | Updatable view with `WITH CHECK OPTION` | `views.sql` |
| 1 – Retail | Place order with stock validation and transaction | `procedures.sql` |
| 1 – Retail | Scalar and inline table-valued functions | `procedures.sql` |
| 1 – Retail | Pending-order follow-up: cursor and set-based version | `cursor.sql` |
| 1 – Retail | Order-status count MongoDB view | `mongo_view.js` |
| 2 – Insurance | Policies due in 30 days view | `views.sql` |
| 2 – Insurance | Policy renewal and audit transaction | `procedures.sql` |
| 2 – Insurance | Premium discount and agent quote functions | `procedures.sql` |
| 2 – Insurance | Lapsed-policy cursor and set-based version | `cursor.sql` |
| 2 – Insurance | Unresolved-complaints MongoDB view | `mongo_view.js` |
| 3 – Telecom | Prepaid subscriber and recharge views | `views.sql` |
| 3 – Telecom | Recharge procedure with output balance | `procedures.sql` |
| 3 – Telecom | Validity and last-five-recharges functions | `procedures.sql` |
| 3 – Telecom | Low-balance notification cursor and set-based version | `cursor.sql` |
| 3 – Telecom | Unread-notification count MongoDB view | `mongo_view.js` |

## How to run

1. Open SQL Server Management Studio and connect to your SQL Server instance.
2. Open one set's `schema.sql` and execute it first.
3. Execute that same set's `views.sql`, `procedures.sql`, and `cursor.sql` in that order.
4. Run the test queries included at the bottom of each SQL file.
5. Open MongoDB Shell, switch to the intended database, and execute that set's `mongo_view.js`.

> **Important:** These are self-contained practice implementations. Each set creates its own tables in the current SQL Server database. Run one set at a time or use a separate database for each set to keep the sample data independent. The scripts use SQL Server T-SQL syntax; MongoDB scripts must be run in `mongosh`, not SSMS.

## Concepts demonstrated

| Concept | Meaning |
|---|---|
| View | A saved query that can present selected rows and columns like a virtual table. |
| `WITH CHECK OPTION` | Prevents inserts or updates through an updatable view when the resulting row would not satisfy the view filter. |
| Stored procedure | A named SQL program that can accept input/output parameters and perform multiple operations. |
| Transaction | Groups operations so they succeed together or are rolled back together. |
| `TRY...CATCH` | Handles runtime errors in T-SQL. |
| Scalar function | Returns one value. |
| Inline table-valued function | Returns a table from a single `SELECT` statement. |
| Cursor | Processes a query result one row at a time. |
| Set-based statement | Processes qualifying rows together, usually more efficiently than a cursor. |
| MongoDB view | A read-only, on-demand aggregation pipeline over a source collection. |

## Cursor versus set-based processing

| Cursor approach | Set-based approach |
|---|---|
| Reads and handles rows one at a time. | Handles all qualifying rows in one statement. |
| Useful when each row needs procedural logic. | Usually simpler and faster for bulk changes. |
| More code and cursor lifecycle management. | Often less code and better scalability. |
| Can have higher overhead. | Lets the database engine optimise the operation. |

## Notes and assumptions

- Table structures and sample rows are included in each `schema.sql` because the assignment brief specifies tasks but does not provide a pre-existing database schema.
- The sample column names, business rules and sample values are illustrative and are documented in the SQL files.
- Premium and tax rates are practice assumptions, not real insurance or tax rules.
- MongoDB views are read-only. Create the source collections and sample documents in the MongoDB database before creating the view.
- Run the cursor version before the set-based version only when you want to compare their outputs. The scripts use `NOT EXISTS` checks to reduce duplicate follow-up/notification inserts when rerun.
