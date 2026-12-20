
# Set 03 - Complexity Analysis

## Task 1: BST for Hub Codes

| Operation | Average Case | Worst Case |
|---|---|---|
| Insert | O(log n) | O(n) |
| Search | O(log n) | O(n) |
| Height Calculation | O(n) | O(n) |
| Inorder Traversal | O(n) | O(n) |

### Space Complexity

- BST storage: O(n)
- Height recursion stack: O(h)
- h represents the height of the tree.

### Observation

A balanced BST has approximately O(log n) height.

A skewed BST can have O(n) height.

Sorted insertion into a normal BST can result
in a skewed tree.
