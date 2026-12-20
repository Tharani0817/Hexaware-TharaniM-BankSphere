
# Task 2 – Technical Notes

## Problem Statement

Sort retail orders by amount in descending order.

## Algorithms Implemented

1. Bubble Sort
2. Merge Sort
3. Python Built-in Sorting

## Algorithm Explanation

### Bubble Sort

Compares adjacent order amounts and swaps them whenever the left amount is smaller than the right amount.

### Merge Sort

Uses Divide and Conquer:
- Divide the list into halves.
- Recursively sort each half.
- Merge the sorted halves.

### Built-in Sorting

Uses Python's sorted() function with:
- key=lambda order: order["amount"]
- reverse=True

## Data Structures Used

- Lists
- Dictionaries

## Important Python Concepts

- Recursion
- List slicing
- Swapping
- Lambda functions
- sorted()
- time.perf_counter()
- statistics.median()

## Sorting Stability

All three implementations preserve the relative order of records having equal amounts.

## Execution

```bash
python task2.py
```

## Result

Orders are successfully sorted by amount in descending order.
The performance of all three algorithms is compared using 10,000 records.
