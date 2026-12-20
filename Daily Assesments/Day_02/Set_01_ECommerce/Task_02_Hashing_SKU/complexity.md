
# Task 2 - Hash Table with Chaining vs Python Dictionary

## 1. Overview

Implemented a custom hash table using separate chaining
and compared its lookup performance with Python's
built-in dictionary.

The benchmark uses 100,000 SKU records.

## 2. Algorithms

1. Polynomial string hashing.
2. Separate chaining for collision resolution.
3. Linear search within a bucket.
4. Python dictionary lookup.
5. Performance measurement using perf_counter().

## 3. Time Complexity

Let:
- n = Number of stored SKUs.
- m = Number of buckets.
- k = Length of the SKU string.
- α = n/m (load factor).

| Operation | Best | Average | Worst |
|---|---|---|---|
| Hash calculation | O(k) | O(k) | O(k) |
| Custom insertion | O(k) | O(k + α) | O(n + k) |
| Custom search | O(k) | O(k + α) | O(n + k) |
| Dictionary insertion | O(1) | O(1) | O(n) |
| Dictionary search | O(1) | O(1) | O(n) |

Note: Python dictionary string hashing may require
O(k) work when a string's hash is calculated initially.
String hash values are cached for subsequent use.

## 4. Space Complexity

| Component | Complexity |
|---|---|
| Custom bucket array | O(m) |
| Custom stored entries | O(n) |
| Python dictionary | O(n) average |
| SKU benchmark input | O(n) |

Overall custom hash table space: O(m + n).

## 5. Collision Handling

Separate chaining stores multiple key-value pairs
inside the same bucket.

When a collision occurs:

1. Calculate the bucket index.
2. Check the existing entries.
3. Preserve different keys in the same bucket.
4. Search the bucket to retrieve the required value.

This prevents one colliding entry from overwriting
another.

## 6. Data Structure Comparison

| Feature | Custom Hash Table | Python Dictionary |
|---|---|---|
| Implementation | Manual | Built-in |
| Collision handling | Separate chaining | Internal handling |
| Average lookup | O(1) | O(1) |
| Worst lookup | O(n) | O(n) |
| Control | High | Limited internal control |
| Practical performance | Python-level implementation | Optimised implementation |

## 7. Benchmark Methodology

- Generate 100,000 SKU records.
- Insert the same records into both structures.
- Use identical lookup keys.
- Measure lookup time with perf_counter().
- Compare elapsed times in seconds.
- Verify that both structures return the same product.

Actual benchmark timings depend on hardware,
Python version and system load.

## 8. Edge Cases

1. Empty hash table.
2. Missing SKU.
3. Invalid SKU type.
4. Empty SKU.
5. Duplicate key insertion.
6. Multiple keys producing the same index.
7. Invalid hash table capacity.

## 9. Conclusion

The custom implementation demonstrates how hashing
and separate chaining work.

Python dictionaries provide an optimised and convenient
way to implement key-value lookups.

Both structures provide average O(1) lookup under
appropriate hashing and distribution assumptions.
