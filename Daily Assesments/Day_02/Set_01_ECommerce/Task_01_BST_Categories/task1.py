
"""
Hexaware Python Training - Day 2
Set 1: E-Commerce Catalogue and Traffic Analysis
Task 1: Binary Search Tree of Product Categories

Operations:
1. Insert categories
2. Search categories
3. Inorder traversal
4. Preorder traversal
5. Postorder traversal
"""

class Node:
    """Represents one node in a Binary Search Tree."""

    def __init__(self, category):
        self.category = category
        self.left = None
        self.right = None

class BinarySearchTree:
    """Implements a Binary Search Tree for product categories."""

    def __init__(self):
        self.root = None

    def insert(self, category):
        """Insert a category into the BST."""

        if not isinstance(category, str) or not category.strip():
            raise ValueError("Category must be a non-empty string.")

        category = category.strip()

        if self.root is None:
            self.root = Node(category)
            return True

        return self._insert_recursive(self.root, category)

    def _insert_recursive(self, current, category):
        """Recursively find the correct insertion position."""

        if category.casefold() == current.category.casefold():
            return False

        if category.casefold() < current.category.casefold():

            if current.left is None:
                current.left = Node(category)
                return True

            return self._insert_recursive(current.left, category)

        else:

            if current.right is None:
                current.right = Node(category)
                return True

            return self._insert_recursive(current.right, category)

    def search(self, category):
        """Search for a category in the BST."""

        if not isinstance(category, str) or not category.strip():
            raise ValueError("Search category must be a non-empty string.")

        return self._search_recursive(self.root, category.strip())

    def _search_recursive(self, current, category):
        """Recursively search for a category."""

        if current is None:
            return False

        target = category.casefold()
        current_value = current.category.casefold()

        if target == current_value:
            return True

        if target < current_value:
            return self._search_recursive(current.left, category)

        return self._search_recursive(current.right, category)

    def inorder(self):
        """Return values using Left -> Root -> Right."""

        result = []
        self._inorder_recursive(self.root, result)
        return result

    def _inorder_recursive(self, current, result):

        if current is not None:
            self._inorder_recursive(current.left, result)
            result.append(current.category)
            self._inorder_recursive(current.right, result)

    def preorder(self):
        """Return values using Root -> Left -> Right."""

        result = []
        self._preorder_recursive(self.root, result)
        return result

    def _preorder_recursive(self, current, result):

        if current is not None:
            result.append(current.category)
            self._preorder_recursive(current.left, result)
            self._preorder_recursive(current.right, result)

    def postorder(self):
        """Return values using Left -> Right -> Root."""

        result = []
        self._postorder_recursive(self.root, result)
        return result

    def _postorder_recursive(self, current, result):

        if current is not None:
            self._postorder_recursive(current.left, result)
            self._postorder_recursive(current.right, result)
            result.append(current.category)

def main():
    """Execute the BST demonstration."""

    bst = BinarySearchTree()

    # 15 sample product categories
    categories = [
        "Electronics",
        "Fashion",
        "Books",
        "Furniture",
        "Grocery",
        "Sports",
        "Beauty",
        "Toys",
        "Home Appliances",
        "Mobile Phones",
        "Computers",
        "Shoes",
        "Accessories",
        "Kitchen",
        "Stationery"
    ]

    print("=" * 60)
    print("HEX AWARE - E-COMMERCE PRODUCT CATEGORY BST")
    print("=" * 60)

    print("\nINSERTING PRODUCT CATEGORIES")
    print("-" * 40)

    inserted_count = 0

    for category in categories:
        if bst.insert(category):
            inserted_count += 1
            print(f"Inserted: {category}")
        else:
            print(f"Duplicate ignored: {category}")

    print(f"\nTotal categories inserted: {inserted_count}")

    # Search demonstration
    print("\nCATEGORY SEARCH")
    print("-" * 40)

    search_categories = [
        "Electronics",
        "Books",
        "Kitchen",
        "Healthcare"
    ]

    for category in search_categories:
        if bst.search(category):
            print(f"{category}: Category found.")
        else:
            print(f"{category}: Category not found.")

    # Traversal demonstrations
    print("\nINORDER TRAVERSAL (Left -> Root -> Right)")
    print(bst.inorder())

    print("\nPREORDER TRAVERSAL (Root -> Left -> Right)")
    print(bst.preorder())

    print("\nPOSTORDER TRAVERSAL (Left -> Right -> Root)")
    print(bst.postorder())

    print("\n" + "=" * 60)
    print("BST EXECUTION COMPLETED")
    print("=" * 60)

if __name__ == "__main__":
    main()