
# Set 02 - Complexity Analysis

## Task 1: Binary Search Tree

| Operation | Average Case | Worst Case |
|---|---|---|
| Insert | O(log n) | O(n) |
| Search | O(log n) | O(n) |
| Inorder Traversal | O(n) | O(n) |
| Preorder Traversal | O(n) | O(n) |
| Postorder Traversal | O(n) | O(n) |

### Space Complexity
- BST storage: O(n)
- Recursive traversal stack: O(h)
- h represents the height of the tree.

### Observation
When the BST is balanced, its height is approximately
O(log n), making insertion and searching efficient.

When values are inserted in an unfavourable order,
the BST can become skewed, resulting in O(n) operations.
