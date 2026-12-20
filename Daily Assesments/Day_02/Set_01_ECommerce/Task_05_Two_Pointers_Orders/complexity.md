
# Task 5 - Two Pointers Gift Card Pair Finder

## 1. Overview

Implemented the Two Pointers technique to find
all unique pairs of order values whose sum equals
a specified gift-card value.

The input list must be sorted in ascending order.

## 2. Time Complexity

Let:
- n = Number of order values.
- p = Number of unique matching pairs.

| Approach | Best | Average | Worst |
|---|---|---|---|
| Brute Force | O(n²) | O(n²) | O(n²) |
| Two Pointers | O(n) | O(n) | O(n) |

### Explanation

The left pointer moves only forward.

The right pointer moves only backward.

Each pointer traverses the list at most once.

Therefore, the algorithm takes O(n) time.

## 3. Space Complexity

| Component | Complexity |
|---|---|
| Input list | O(n), existing input |
| Pointer variables | O(1) |
| Auxiliary algorithm space | O(1) |
| Matching pairs | O(p) |

Overall additional space including output: O(p + 1).

## 4. Algorithm Explanation

1. Initialise left pointer at index 0.
2. Initialise right pointer at the final index.
3. Calculate the sum of both values.
4. If sum equals target, store the pair.
5. Move both pointers inward.
6. Skip duplicate values.
7. If sum is smaller, move left forward.
8. If sum is greater, move right backward.
9. Continue until left is no longer smaller than right.

## 5. Algorithm Comparison

| Feature | Brute Force | Two Pointers |
|---|---|---|
| Number of pointers | Not applicable | Two |
| Requires sorted input | No | Yes |
| Time complexity | O(n²) | O(n) |
| Repeated comparisons | Many | Fewer |
| Efficiency | Lower | Higher |

## 6. Duplicate Handling

The algorithm skips repeated values after
finding a matching pair.

This ensures that every distinct value pair
is reported only once.

## 7. Edge Cases

1. Empty list.
2. Single-element list.
3. No matching pair.
4. Multiple matching pairs.
5. Duplicate values.
6. Target smaller than all possible sums.
7. Target larger than all possible sums.
8. Unsorted input.
9. Invalid numeric values.

## 8. Conclusion

The Two Pointers technique efficiently finds
all unique pairs in a sorted list.

It improves the time complexity from O(n²)
to O(n) compared with brute force.

It is particularly useful for sorted-array
problems involving target sums.
