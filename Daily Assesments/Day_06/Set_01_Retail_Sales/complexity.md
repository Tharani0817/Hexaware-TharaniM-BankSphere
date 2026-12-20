
# Set 01 – Complexity Analysis

Let N represent the number of relevant database records.

| Operation | Approximate Complexity |
|---|---|
| Full table scan | O(N) |
| GROUP BY | O(N) expected with hashing |
| GROUP BY with sorting | O(N log N) |
| ORDER BY | O(N log N) |
| TOP 5 | Depends on sorting or execution plan |
| LEFT JOIN | Depends on join strategy and indexes |
| MongoDB $unwind | O(N × average array length) |
| MongoDB $group | O(N) expected |
| MongoDB $sort | O(N log N) |
| MongoDB $limit | O(1) additional result storage for fixed limit, excluding execution internals |

## Function Analysis

- COUNT and SUM: O(N) over scanned records.
- AVG: O(N) over scanned records.
- ROUND: O(1) per value.
- UPPER and CONCAT: Depend on string length.
- DATEDIFF: O(1) per date pair.

## Space Complexity

Grouping operations may require O(G) memory, where G is the number of groups.

Sorting may require O(N) additional memory depending on the database execution plan.

## Conclusion

Indexes, suitable join strategies and efficient aggregation can improve reporting performance. Actual execution costs depend on database size, indexes and query plans.
