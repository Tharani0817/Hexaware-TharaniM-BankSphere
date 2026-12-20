
# Set 02 – Complexity Analysis

Let N represent the number of records.

| Operation | Approximate Complexity |
|---|---|
| Table scan | O(N) |
| GROUP BY | O(N) expected with hashing |
| ORDER BY | O(N log N) |
| TOP 5 | Depends on execution plan |
| JOIN | Depends on indexes and join strategy |
| COUNT | O(N) over scanned rows |
| SUM | O(N) over scanned rows |
| AVG | O(N) over scanned rows |
| CASE | O(1) per evaluated row |
| DATEDIFF | O(1) per date pair |
| MongoDB $group | O(N) expected |
| MongoDB $sort | O(N log N) |
| MongoDB $limit | Depends on preceding execution |

## Space Complexity

Grouping can require O(G) memory, where G represents the number of groups.

Sorting can require O(N) additional memory, depending on the execution plan.

MongoDB aggregation pipelines also require memory for grouping and sorting.

## Conclusion

Aggregation, indexing and appropriate filtering improve reporting efficiency.
