
# Set 01 – Complexity Analysis

Let N represent the number of transaction records.

| Operation | Approximate Complexity |
|---|---|
| Account lookup with primary key | O(log N) |
| Account update | O(log N), excluding index maintenance |
| Transaction insertion | O(log N) with indexed constraints |
| Transaction rollback | Depends on transaction log and changes |
| ROW_NUMBER | O(N log N) if sorting is required |
| LAG | O(N) after ordering |
| Running SUM | O(N) after ordering |
| CTE | Depends on the underlying query plan |
| MongoDB transaction | Depends on operations and transaction overhead |

## Space Complexity

- Statement processing: O(N) in a general materialised sorting plan.
- Running aggregation: O(N) if intermediate rows are materialised.
- Transaction logs: Proportional to modifications.
- MongoDB transaction state: Depends on the number and size of operations.

## Conclusion

Transactions protect financial consistency. Window functions simplify statement calculations, while indexing improves account and transaction retrieval.
