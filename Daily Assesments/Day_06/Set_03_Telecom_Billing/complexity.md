
# Set 03 – Complexity Analysis

Let N represent the number of database records.

| Operation | Approximate Complexity |
|---|---|
| Table scan | O(N) |
| SUM | O(N) |
| AVG | O(N) |
| COUNT | O(N) |
| GROUP BY | O(N) expected with hashing |
| ORDER BY | O(N log N) |
| TOP 10 | Depends on execution plan |
| LEFT JOIN | Depends on join strategy |
| DATEDIFF | O(1) per date pair |
| CASE | O(1) per evaluated row |
| MongoDB $group | O(N) expected |
| MongoDB $sort | O(N log N) |
| MongoDB $limit | Depends on preceding operations |

## Space Complexity

Grouping operations may require O(G) memory, where G is the number of groups.

Sorting operations can require O(N) additional memory depending on execution plans.

MongoDB aggregation may require memory for intermediate grouped results.

## Conclusion

Efficient aggregation, indexing and filtering improve telecom reporting performance. Actual performance depends on database volume and execution plans.
