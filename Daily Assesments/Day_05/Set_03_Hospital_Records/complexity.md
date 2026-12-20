
# Set 03 – Complexity Analysis

## Task 1 – Normalisation

Database normalisation is a design process rather than a conventional algorithm.

| Normal Form | Objective |
|---|---|
| 1NF | Atomic values |
| 2NF | Remove partial dependencies |
| 3NF | Remove transitive dependencies |

The final design separates Patient, Doctor, Department, Visit and Billing.

## Task 2 – Database Creation

| Operation | Complexity |
|---|---|
| Table creation | No universal Big-O estimate |
| Indexed primary key lookup | O(log N) |
| Indexed foreign key lookup | Approximately O(log N) |

## Task 3 – ALTER TABLE

| Operation | Purpose |
|---|---|
| ADD COLUMN | Adds a new attribute |
| RENAME TABLE | Changes table name |
| DROP CONSTRAINT | Removes a validation rule |

Execution cost depends on the database engine, table size and whether existing data must be modified or validated.

## Task 4 – SQL Queries

| Operation | Approximate Complexity |
|---|---|
| INSERT | O(log N) with indexed constraints |
| Indexed UPDATE | O(log N), excluding maintenance |
| Indexed DELETE | O(log N), excluding maintenance |
| Full table retrieval | O(N) |
| LIKE with leading wildcard | O(N) in a typical scan |
| Indexed date range retrieval | O(log N + K) |

K represents the number of matching records.

## Task 5 – MongoDB

| Operation | Approximate Complexity |
|---|---|
| insertMany | O(N) |
| find without index | O(N) |
| find with suitable index | Approximately O(log N + K) |
| Schema validation | Depends on document size |

## Space Complexity

- Relational database records: O(N).
- MongoDB clinical note documents: O(N).
- Indexes require additional storage.
- Clinical document storage depends on the number and size of observations and test results.

## Conclusion

Database normalisation reduces unnecessary duplication. Indexes improve retrieval efficiency, and MongoDB supports flexible clinical documents with validation.
