
# Set 03 – Complexity Analysis

Let N represent the number of records.

| Operation | Approximate Complexity |
|---|---|
| INNER JOIN | Depends on join strategy |
| LEFT JOIN | Depends on join strategy |
| SELF JOIN | Depends on indexes and matching records |
| IN | Depends on subquery size |
| NOT IN | Depends on subquery size |
| EXISTS | Depends on matching lookup |
| NOT EXISTS | Depends on matching lookup |
| ANY | Depends on subquery size |
| ALL | Depends on subquery size |
| GROUP BY | O(N) expected with hashing |
| ORDER BY | O(N log N) |
| MongoDB $lookup | Depends on matching foreign records |

## Space Complexity

- Hash joins may require O(N + M).
- Grouping may require O(G).
- Sorting may require O(N).
- MongoDB lookup arrays require memory proportional to the matched documents.

## Conclusion

Indexes on product_id, customer_id, store_id and return_id improve query performance.
