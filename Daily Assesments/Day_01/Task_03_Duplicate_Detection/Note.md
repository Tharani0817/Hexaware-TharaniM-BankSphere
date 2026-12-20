
# Task 3 – Technical Notes

## Problem Statement

Detect duplicate retail orders based on:
- Same customerId
- Same amount
- Same minute

## Data Structure Used

Python Set

## Algorithm Explanation

1. Load orders from the CSV file.
2. Extract customer ID, amount and timestamp.
3. Convert timestamp into minute-level precision.
4. Create a tuple containing the three values.
5. Check whether the tuple already exists in the set.
6. If it exists, identify the order as a duplicate.
7. Otherwise, insert the tuple into the set.

## Important Python Concepts

- Sets
- Tuples
- Hashing
- Dictionaries
- CSV processing
- datetime module
- Decimal data type

## Why Set?

Set membership checking is O(1) on average, making it suitable for detecting duplicate combinations efficiently.

## Execution

```bash
python task3.py
```

## Result

Duplicate orders are successfully identified using a hash-based structure.
