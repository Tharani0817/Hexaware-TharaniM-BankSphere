
# Task 2 – Sorting Algorithms

## Complexity Analysis

### 1. Bubble Sort

| Case | Time Complexity | Explanation |
|---|---|---|
| Best Case | O(n) | Already sorted with early stopping |
| Average Case | O(n²) | Repeated adjacent comparisons |
| Worst Case | O(n²) | Maximum comparisons and swaps |
| Space Complexity | O(n) | Copy of input list; O(1) auxiliary space |

### 2. Merge Sort

| Case | Time Complexity | Explanation |
|---|---|---|
| Best Case | O(n log n) | Repeated divide and merge |
| Average Case | O(n log n) | Consistent division and merging |
| Worst Case | O(n log n) | Same asymptotic complexity |
| Space Complexity | O(n) | Additional lists used during merging |

### 3. Python Built-in Sort

| Case | Time Complexity | Explanation |
|---|---|---|
| Best Case | O(n) | Already ordered or favourable runs |
| Average Case | O(n log n) | Typical sorting performance |
| Worst Case | O(n log n) | Timsort worst-case bound |
| Space Complexity | O(n) | Temporary storage |

## Algorithm Comparison

| Parameter | Bubble Sort | Merge Sort | Built-in Sort |
|---|---|---|---|
| Technique | Adjacent swapping | Divide and Conquer | Timsort |
| Stability | Stable | Stable | Stable |
| Worst Time | O(n²) | O(n log n) | O(n log n) |
| Extra Space | O(1) auxiliary | O(n) | O(n) |

## Benchmark Dataset

- Number of records: 10,000
- Sorting order: Descending
- Sorting key: Order amount
- Benchmark repetitions: 5
- Measurement: Median execution time

## Conclusion

Merge Sort is more efficient than Bubble Sort for large datasets.
Python's built-in Timsort is generally the preferred practical option.
