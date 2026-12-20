
# Set 02 – Complexity Analysis

Let N represent the number of records.

| Operation | Approximate Complexity |
|---|---|
| JOIN | Depends on execution plan |
| SELF JOIN | Depends on indexes and matching records |
| EXISTS | Depends on matching lookup |
| NOT EXISTS | Depends on matching lookup |
| Correlated subquery | Can approach O(N²) without optimisation |
| Uncorrelated aggregate | Typically O(N) |
| GROUP BY | O(N) expected with hashing |
| MAX | O(N) over scanned records |
| AVG | O(N) over scanned records |
| MongoDB $lookup | Depends on foreign collection and indexes |
| MongoDB $sort | O(N log N) |

## Space Complexity

- Hash join: O(N + M) worst case.
- Hash grouping: O(G).
- Nested query: Depends on execution plan.
- Lookup results: Depends on matching document count.

## Conclusion

Indexing customer_id, branch_id, loan_id and repayment_date can improve query performance.
