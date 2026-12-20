
# Set 03 – Retail Inventory Complexity

Let N represent the number of products or sales records.

| Operation | Approximate Complexity |
|---|---|
| Product primary key lookup | O(log N) |
| Conditional stock update | O(log N) with index |
| Order insertion | O(log N) with indexed constraints |
| Order-line insertion | O(log N) with indexed constraints |
| Correlated subquery | Can approach O(N²) without optimisation |
| GROUP BY | O(N) expected with hashing |
| ROW_NUMBER | O(N log N) if sorting is required |
| LAG | O(N) after ordering |
| LEAD | O(N) after ordering |
| MongoDB $inc | Depends on document and indexes |

## Space Complexity

- Product grouping: O(G), where G is the number of groups.
- Ranking: O(N) in a general sorting plan.
- Monthly comparison: O(N) for materialised intermediate rows.
- Transactions: Depends on the number of modified records.

## Conclusion

Conditional updates and transactions prevent overselling. CTEs and window functions simplify product ranking and monthly sales analysis.
