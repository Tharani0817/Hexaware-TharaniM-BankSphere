
# Task 4 - Busiest Continuous 3-Hour Window

## 1. Overview

Implemented the Sliding Window algorithm to identify
the busiest continuous three-hour period from
24 hours of requests-per-minute data.

Input contains 1,440 values.

Window size is 180 minutes.

## 2. Time Complexity

Let:
- n = Number of input elements.
- k = Window size.

| Approach | Best Case | Average Case | Worst Case |
|---|---|---|---|
| Brute Force | O(n*k) | O(n*k) | O(n*k) |
| Sliding Window | O(n) | O(n) | O(n) |

### Sliding Window Explanation

1. Calculate the initial window sum in O(k).
2. Remove the outgoing element.
3. Add the incoming element.
4. Update the maximum sum.
5. Repeat for remaining elements.

Total complexity:

O(k) + O(n-k) = O(n).

## 3. Space Complexity

| Component | Space Complexity |
|---|---|
| Input traffic list | O(n) |
| Sliding window auxiliary space | O(1) |
| Result variables | O(1) |

Overall program space: O(n), including input data.

Auxiliary algorithm space: O(1).

## 4. Algorithm Comparison

| Feature | Brute Force | Sliding Window |
|---|---|---|
| Calculation | Recalculate every window | Reuse previous sum |
| Repeated work | High | Low |
| Time complexity | O(n*k) | O(n) |
| Efficiency | Lower | Higher |

## 5. Edge Cases

1. Empty input list.
2. Window size equal to input length.
3. Window size greater than input length.
4. Window size equal to zero.
5. Negative request counts.
6. Non-integer request counts.
7. Multiple windows having the same maximum.
8. All request counts being zero.

The implementation retains the earliest window
when multiple windows have the same maximum.

## 6. Conclusion

Sliding Window efficiently identifies the maximum
sum of a continuous fixed-size window.

It avoids recalculating the complete window sum
after every movement.

The algorithm improves the time complexity from
O(n*k) to O(n).
