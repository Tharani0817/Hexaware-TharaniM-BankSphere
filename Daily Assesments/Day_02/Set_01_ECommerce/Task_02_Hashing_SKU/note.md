
# Task 2 - Custom Hash Table with Chaining vs Python Dictionary

## 1. Problem Statement

Implement a custom hash table using separate chaining
for SKU lookup, demonstrate a collision and compare
its lookup performance with Python's built-in dictionary
using 100,000 SKUs.

## 2. Objective

- Understand hashing.
- Implement a custom hash function.
- Understand collision handling.
- Implement separate chaining.
- Learn Python dictionaries.
- Compare lookup performance.

## 3. Business Scenario

An e-commerce platform stores a large number of
products identified by unique SKU values.

The application requires fast product lookups.

Hash tables help retrieve products efficiently
without scanning an entire list.

## 4. Algorithms Implemented

1. Polynomial hash function.
2. Separate chaining.
3. Custom hash table insertion.
4. Custom hash table searching.
5. Python dictionary lookup.
6. Performance benchmarking.

## 5. Data Structures Used

- List: Stores hash table buckets.
- Nested lists: Support collision chaining.
- Tuple: Stores SKU and product pairs.
- Dictionary: Implements Python's built-in HashMap.

## 6. Implementation Explanation

### Custom Hash Function

The polynomial hash function converts a SKU string
into a numerical bucket index.

Each character contributes to the hash value using
its Unicode representation.

### Collision Handling

Different SKUs can produce the same bucket index.

Separate chaining stores these entries in the same
bucket without losing data.

### Custom Search

The hash function calculates the bucket index.
The program searches the selected bucket for the SKU.

### Python Dictionary

Python's built-in dictionary provides key-value
storage and automatically manages hashing.

### Benchmark

The program generates 100,000 SKUs and measures
lookup time for both implementations.

## 7. Important Python Concepts

- Classes and objects
- Lists and nested lists
- Dictionaries
- Tuples
- List comprehension
- enumerate()
- ord()
- Modulo operator
- perf_counter()
- String formatting
- Exception handling

## 8. Edge Cases

- Empty hash table.
- Missing SKU.
- Duplicate SKU.
- Collision between different SKUs.
- Invalid SKU input.
- Invalid table capacity.

## 9. Input Data

No external CSV file is required.

The program generates 100,000 SKU records using
the generate_sku_data() function.

## 10. Execution Instructions

Run:

python task2.py

Capture actual execution output:

python task2.py | Tee-Object -FilePath output.txt

## 11. Result and Conclusion

The program demonstrates a custom hash table
with separate chaining and compares it with
Python's built-in dictionary.

The benchmark measures the lookup time for
100,000 SKU records.

The results demonstrate the practical performance
advantages of Python's optimised dictionary
implementation.
