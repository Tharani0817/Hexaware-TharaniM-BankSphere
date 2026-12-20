
# Task 1 - Binary Search Tree of Product Categories

## 1. Problem Statement

Build a Binary Search Tree of 15 sample e-commerce
product categories.

Implement insertion, searching and the three traversal
methods: inorder, preorder and postorder.

## 2. Objective

- Understand Binary Search Tree implementation.
- Store product categories hierarchically.
- Perform efficient category searches.
- Understand recursive algorithms.
- Compare the three tree traversal techniques.

## 3. Business Scenario

An e-commerce platform requires an organised structure
for storing and searching product categories.

A BST is used to organise categories based on their
alphabetical order.

## 4. Algorithms Implemented

1. BST insertion
2. BST searching
3. Inorder traversal
4. Preorder traversal
5. Postorder traversal

## 5. Data Structures Used

- Node: Stores a category and its child references.
- Binary Search Tree: Maintains left and right
  subtrees.
- List: Stores traversal results.

## 6. Algorithm Explanation

### Insertion

Compare the new category with the current node.

- Smaller value: Move left.
- Greater value: Move right.
- Equal value: Ignore duplicate.

Repeat until an empty position is found.

### Searching

Compare the target category with the current node.

- Equal: Category found.
- Smaller: Search left subtree.
- Greater: Search right subtree.

### Inorder

Left -> Root -> Right

Produces alphabetically sorted categories.

### Preorder

Root -> Left -> Right

Visits the root before its children.

### Postorder

Left -> Right -> Root

Visits children before the root.

## 7. Important Python Concepts

- Classes and objects
- Constructors
- Recursion
- Conditional statements
- Lists
- String casefold()
- Return statements
- None values

## 8. Implementation Approach

1. Create a Node class.
2. Create a BinarySearchTree class.
3. Implement recursive insertion.
4. Implement recursive searching.
5. Implement all three traversals.
6. Insert 15 sample categories.
7. Search for existing and missing categories.
8. Display traversal results.

## 9. Edge Cases

- Empty BST.
- Duplicate category.
- Missing category.
- Invalid empty string.
- Different letter cases.
- Skewed tree.

## 10. Execution Instructions

Open the Task_01_BST_Categories folder.

Execute:

python task1.py

To capture output:

python task1.py | Tee-Object -FilePath output.txt

## 11. Result and Conclusion

The program implements a Binary Search Tree for
e-commerce product categories.

It demonstrates insertion, searching and all three
traversal methods using 15 sample categories.

Inorder traversal provides alphabetical ordering.