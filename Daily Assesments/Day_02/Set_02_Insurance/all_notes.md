
# Set 02 - Insurance Claims Processing

## Task 1: Binary Search Tree for Claim IDs

### Objective
Create a Binary Search Tree to store insurance claim IDs.
Implement insertion, searching and three tree traversals.

### Data Structure
Binary Search Tree (BST).

### Algorithm
1. Create a node for every claim ID.
2. Insert smaller IDs into the left subtree.
3. Insert larger IDs into the right subtree.
4. Search by comparing the target with the current node.
5. Implement inorder, preorder and postorder traversals.

### Traversals
- Inorder: Left -> Root -> Right
- Preorder: Root -> Left -> Right
- Postorder: Left -> Right -> Root

### Observation
Inorder traversal produces claim IDs in ascending order
because of the BST ordering property.

### Conclusion
BST supports efficient insertion and searching when
the tree is reasonably balanced.
