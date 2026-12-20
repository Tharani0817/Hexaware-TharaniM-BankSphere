
# Task 1 – Searching Algorithms

## Complexity Analysis

### 1. Linear Search

| Case | Time Complexity | Explanation |
|---|---|---|
| Best Case | O(1) | Target found at first position |
| Average Case | O(n) | Multiple elements are checked |
| Worst Case | O(n) | Target found at last position or absent |
| Space Complexity | O(1) | Uses constant extra space |

### 2. Binary Search

| Case | Time Complexity | Explanation |
|---|---|---|
| Best Case | O(1) | Target found at middle position |
| Average Case | O(log n) | Search space is halved repeatedly |
| Worst Case | O(log n) | Maximum number of divisions |
| Space Complexity | O(1) | Iterative implementation |

## Comparison

| Parameter | Linear Search | Binary Search |
|---|---|---|
| Data Requirement | Sorted or unsorted | Must be sorted |
| Search Technique | Sequential | Divide search space in half |
| Worst Case | O(n) | O(log n) |
| Extra Space | O(1) | O(1) |

## Benchmark Dataset

- Number of records: 50,000
- Target order ID: 49,999
- Benchmark repetitions: 5
- Measurement: Median execution time

## Conclusion

Binary Search is more efficient for large sorted datasets.
Linear Search is suitable for small datasets or unsorted data.
