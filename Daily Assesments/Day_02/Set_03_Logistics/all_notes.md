
# Set 03 - Logistics Network and Delivery Windows

## Task 1: Binary Search Tree for Hub Codes

### Objective
Store delivery hub codes in a BST and implement
insertion, searching and height calculation.

### Data Structure
Binary Search Tree (BST).

### Algorithm
1. Create a node for each hub code.
2. Insert smaller alphabetical codes on the left.
3. Insert larger alphabetical codes on the right.
4. Search by comparing the target with the current node.
5. Calculate height using recursive traversal.

### Tree Height
Height is measured in edges:
- Empty tree = -1
- Leaf node = 0

### Effect of Sorted Input
Inserting sorted values can create a skewed BST.
This increases the height and can make searching
and insertion take O(n) time.

### Conclusion
BST supports hub-code insertion and searching.
A balanced tree gives better performance than
a skewed tree.
