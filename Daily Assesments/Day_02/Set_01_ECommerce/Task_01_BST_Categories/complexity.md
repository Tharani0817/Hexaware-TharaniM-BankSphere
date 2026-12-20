
# Task 1 - Binary Search Tree Complexity Analysis

## 1. Overview

Implemented a Binary Search Tree (BST) to store and search
e-commerce product categories.

Let:
- n = Number of nodes
- h = Height of the BST

## 2. Time Complexity

| Operation | Best Case | Average Case | Worst Case |
|---|---|---|---|
| Insertion | O(1) | O(log n) | O(n) |
| Search | O(1) | O(log n) | O(n) |
| Inorder | O(n) | O(n) | O(n) |
| Preorder | O(n) | O(n) | O(n) |
| Postorder | O(n) | O(n) | O(n) |

### Explanation

- Best case: The required node is the root or insertion
  happens immediately.
- Average case: A reasonably balanced BST requires
  approximately logarithmic operations.
- Worst case: A completely skewed BST may require
  visiting all nodes.

## 3. Space Complexity

| Component | Space Complexity |
|---|---|
| BST storage | O(n) |
| Recursive insertion | O(h) |
| Recursive search | O(h) |
| Traversal result | O(n) |
| Traversal recursion | O(h) |

Overall auxiliary space for traversal: O(n), including
the returned list.

## 4. Algorithm Comparison

| Data Structure | Search | Insertion | Ordering |
|---|---|---|---|
| List | O(n) | O(n) | Insertion order |
| HashMap | O(1) average | O(1) average | No BST ordering |
| BST | O(log n) average | O(log n) average | Sorted traversal |

HashMap provides faster average lookup, but it does
not directly provide the BST's ordered traversal behaviour.

## 5. Edge Cases

1. Empty tree.
2. Searching for a missing category.
3. Inserting duplicate categories.
4. Case-insensitive category comparison.
5. Empty or invalid category input.
6. Sorted insertion causing a skewed tree.

## 6. Conclusion

A Binary Search Tree provides hierarchical storage,
efficient average-case searching and three useful
traversal methods.

Inorder traversal produces categories in alphabetical
order because the tree follows the BST ordering rule.

However, an unbalanced BST can degrade to O(n)
search and insertion time.