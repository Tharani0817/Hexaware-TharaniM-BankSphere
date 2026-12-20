
# Task 3 – Hash-Based Duplicate Detection

## Complexity Analysis

### Hash-Based Duplicate Detection

| Operation | Average Time Complexity | Explanation |
|---|---|---|
| Set creation | O(1) | Empty set initialization |
| Tuple creation | O(1) | Fixed number of values |
| Set membership check | O(1) | Hash-based lookup |
| Set insertion | O(1) | Hash-based insertion |
| Processing all orders | O(n) | Each order is processed once |
| Overall Time | O(n) | Linear traversal |
| Space Complexity | O(n) | Stores unique order combinations |

## Data Structure Comparison

| Data Structure | Lookup | Insertion | Duplicate Detection |
|---|---|---|---|
| List | O(n) | O(1) append | Requires scanning |
| Set | O(1) average | O(1) average | Efficient |
| Dictionary | O(1) average | O(1) average | Efficient using keys |

## Duplicate Identification Key

(customerId, amount, minute)

An order is considered a duplicate when all three values match.

## Benchmark / Test Dataset

- Number of records: 8
- Data structure: Python Set
- Duplicate conditions: Same customer ID, amount and minute.

## Conclusion

A Python Set provides efficient duplicate detection using hashing.

Average Time Complexity: O(n)

Space Complexity: O(n)
