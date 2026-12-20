
# Task 5 - Two Pointers Gift Card Pair Finder

## 1. Problem Statement

Given a sorted list of order values, identify
all pairs that add up to a specified gift-card value
using the Two Pointers technique.

## 2. Objective

- Understand the Two Pointers pattern.
- Work with sorted arrays.
- Find target-sum pairs.
- Handle duplicate values.
- Optimise pair searching.

## 3. Business Scenario

An e-commerce platform offers gift cards.

Customers want to identify two order values
whose combined value equals the gift-card amount.

The application must identify all matching pairs
efficiently.

## 4. Algorithm Implemented

Two Pointers.

## 5. Data Structures Used

- Python List: Stores sorted order values.
- Tuple: Represents each matching pair.
- Python List: Stores all matching pairs.
- Integer variables: Maintain left and right pointers.

## 6. Implementation Approach

1. Validate the input list.
2. Verify that the values are sorted.
3. Initialise the left pointer at the beginning.
4. Initialise the right pointer at the end.
5. Calculate the sum of both values.
6. Compare the sum against the target.
7. Move pointers based on the comparison.
8. Store matching pairs.
9. Skip duplicate values.
10. Return all unique matching pairs.

## 7. Important Python Concepts

- Lists
- Tuples
- Functions
- While loops
- Conditional statements
- List indexing
- len()
- any()
- range()
- Exception handling

## 8. Edge Cases

- Empty input.
- Single-element input.
- Duplicate values.
- Missing matching pairs.
- Multiple matching pairs.
- Unsorted input.
- Invalid numeric values.

## 9. Input Data

No external CSV file is required.

Sample order values and gift-card amounts
are defined directly inside the Python program.

## 10. Execution Instructions

Run:

python task5.py

Capture actual output:

python task5.py | Tee-Object -FilePath output.txt

## 11. Result and Conclusion

The program finds all unique pairs of order values
that equal the specified gift-card value.

The Two Pointers algorithm achieves O(n) time
complexity when the input is already sorted.
