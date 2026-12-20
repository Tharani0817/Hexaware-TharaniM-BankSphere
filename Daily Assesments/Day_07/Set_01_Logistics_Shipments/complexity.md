
# Set 01 – Complexity Analysis

Let N represent the number of records.

| Operation | Approximate Complexity |
|---|---|
| INNER JOIN | Depends on join strategy |
| LEFT JOIN | Depends on join strategy |
| FULL OUTER JOIN | Depends on join strategy |
| SELF JOIN | Depends on join strategy |
| EXISTS | Depends on matching lookup and indexes |
| IN | Depends on subquery size and execution plan |
| ANY / ALL | Depends on subquery size and execution plan |
| Nested subquery | Depends on correlation and optimizer |
| GROUP BY | O(N) expected with hashing |
| MongoDB $lookup | Depends on foreign collection size and indexes |

## Nested Query

The second-highest shipping cost query uses nested aggregate lookups.

With suitable indexes on origin_hub_id and shipping_cost, performance can improve significantly.

## Space Complexity

- Hash joins may require O(N + M) memory.
- Hash grouping may require O(G) memory.
- Sorting may require O(N) additional memory.
- MongoDB lookup arrays require memory proportional to matched documents.

## Conclusion

Indexes on foreign keys and join columns are important for efficient relational joins and MongoDB lookups.
