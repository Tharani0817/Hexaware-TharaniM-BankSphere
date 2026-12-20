
# Set 02 – Complexity Analysis

## Task 1 – Database Normalisation

Normalisation is a database design process rather than a standalone computational algorithm.

| Normal Form | Objective |
|---|---|
| 1NF | Atomic values |
| 2NF | Eliminate partial dependencies |
| 3NF | Eliminate transitive dependencies |
| BCNF | Every determinant must be a candidate key |

## Task 2 – Database Operations

| Operation | Complexity |
|---|---|
| Indexed primary key lookup | O(log N) |
| Indexed foreign key lookup | Approximately O(log N) |
| Table creation | No universal Big-O estimate |

## Task 3 – DDL Operations

| Operation | Description |
|---|---|
| DELETE | Removes qualifying rows |
| TRUNCATE | Removes all rows and resets identity on commit |
| DROP | Removes table definition and data |

Actual execution costs depend on the database engine, indexes and storage.

## Task 4 – SQL Queries

| Query | Approximate Complexity |
|---|---|
| Indexed WHERE lookup | O(log N) |
| Full table scan | O(N) |
| UPDATE with indexed predicate | O(log N), excluding maintenance |
| DELETE with indexed predicate | O(log N), excluding maintenance |
| BETWEEN with suitable index | O(log N + K) |
| IN with suitable index | Depends on number of search values and index |

K represents the number of matching records.

## Task 5 – MongoDB

| Operation | Complexity |
|---|---|
| insertMany | O(N) |
| find without index | O(N) |
| sort without index | O(N log N) |
| limit(5) after sorting | Does not eliminate the sorting cost |
| find with suitable index | Approximately O(log N + K) |

## Space Complexity

- Relational records: O(N)
- MongoDB activity documents: O(N)
- MongoDB capped collection: Bounded by configured storage capacity.
- Indexes require additional storage.

## Conclusion

Indexes improve retrieval efficiency. Capped collections provide bounded storage, while relational constraints preserve banking data integrity.
