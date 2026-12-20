
# Set 01 – Complexity Analysis

## Task 1 – Normalisation

Algorithmic complexity is not applicable to schema decomposition.

| Normal Form | Purpose |
|---|---|
| 1NF | Atomic values |
| 2NF | Remove partial dependencies |
| 3NF | Remove transitive dependencies |

## Task 2 – Database Creation

Database schema creation does not have a meaningful standard Big-O complexity.

Primary key and foreign key constraints establish data integrity.

## Task 3 – Data Insertion

Let N represent the number of existing records.

| Operation | Approximate Complexity |
|---|---|
| Single insertion with indexed keys | O(log N) |
| N insertions | Approximately O(N log N) |
| Primary key lookup | O(log N) |
| Foreign key validation | Approximately O(log N) with indexed parent keys |

## Task 4 – Update and Delete

| Operation | Approximate Complexity |
|---|---|
| Indexed SELECT | O(log N) |
| Indexed UPDATE | O(log N), excluding index maintenance |
| Indexed DELETE | O(log N), excluding cascading effects |

## Task 5 – MongoDB

| Operation | Complexity |
|---|---|
| insertMany | Approximately O(N) |
| find without index | O(N) |
| find with suitable index | Approximately O(log N) |
| updateOne | O(N) worst case without index |
| deleteOne | O(N) worst case without index |

## Space Complexity

- SQL insertion: O(N) additional stored records.
- MongoDB insertion: O(N) additional documents.
- Indexed database operations require additional index storage.
- Retrieval space depends on the result size.

## Conclusion

Indexes improve lookup efficiency, while database constraints maintain data integrity. Actual performance depends on indexes, storage engines, data volume and execution plans.
