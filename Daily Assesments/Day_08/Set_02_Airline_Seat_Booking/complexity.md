
# Set 02 – Airline Seat Booking Complexity

Let N represent the number of bookings.

| Operation | Approximate Complexity |
|---|---|
| Seat primary-key lookup | O(log N) |
| Unique constraint lookup | O(log N) |
| Booking insertion | O(log N) with indexes |
| RANK | O(N log N) if sorting is required |
| DENSE_RANK | O(N log N) if sorting is required |
| SUM OVER | O(N) after ordering |
| CTE | Depends on execution plan |
| MongoDB $inc / $set | Depends on document and indexes |

## Space Complexity

- Ranking: O(N) in a general sorting plan.
- Running total: O(N) if intermediate rows are materialised.
- Transaction log: Proportional to modifications.
- MongoDB transaction state: Depends on transaction size.

## Conclusion

Unique constraints and appropriate locks protect seat availability. Window functions support passenger ranking and cumulative revenue analysis.
