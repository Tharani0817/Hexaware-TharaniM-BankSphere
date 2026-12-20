
# Task 1 – Technical Notes

## Problem Statement

Implement Linear Search and Binary Search to retrieve an order using its order ID from orders.csv.

## Data Structure Used

- Python List
- Dictionary for individual order records

## Algorithm Explanation

### Linear Search

Checks each order sequentially until the required order ID is found.

### Binary Search

Uses low, high and mid pointers to repeatedly divide the sorted search space into two halves.

## Important Python Concepts

- Functions
- Lists
- Dictionaries
- Loops
- Conditional statements
- CSV module
- Time measurement using time.perf_counter()

## Important Observation

Binary Search requires sorted input, whereas Linear Search does not.

## Execution

Run the program using:

```bash
python task1.py
```

## Result

Both algorithms successfully retrieve orders by order ID.
Their performance differs based on dataset size and target position.
