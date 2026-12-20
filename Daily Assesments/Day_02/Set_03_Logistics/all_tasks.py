
# ============================================================
# HEXAWARE - DAY 02
# SET 03: LOGISTICS NETWORK AND DELIVERY WINDOWS
# TASK 1: BINARY SEARCH TREE FOR HUB CODES
# ============================================================


# Node represents one delivery hub
class Node:

    def __init__(self, hub_code):
        self.hub_code = hub_code
        self.left = None
        self.right = None


# Binary Search Tree
class HubBST:

    def __init__(self):
        self.root = None

    # Insert a hub code
    def insert(self, hub_code):

        if self.root is None:
            self.root = Node(hub_code)
            return

        current = self.root

        while True:

            if hub_code < current.hub_code:

                if current.left is None:
                    current.left = Node(hub_code)
                    return

                current = current.left

            elif hub_code > current.hub_code:

                if current.right is None:
                    current.right = Node(hub_code)
                    return

                current = current.right

            else:
                print(f"Duplicate hub ignored: {hub_code}")
                return

    # Search for a hub
    def search(self, hub_code):

        current = self.root

        while current is not None:

            if current.hub_code == hub_code:
                return True

            elif hub_code < current.hub_code:
                current = current.left

            else:
                current = current.right

        return False

    # Calculate tree height
    # Height is measured in EDGES.
    # Empty tree = -1, leaf node = 0.
    def height(self, node):

        if node is None:
            return -1

        left_height = self.height(node.left)
        right_height = self.height(node.right)

        return 1 + max(left_height, right_height)

    # Inorder traversal
    def inorder(self, node):

        if node is not None:
            self.inorder(node.left)
            print(node.hub_code, end=" ")
            self.inorder(node.right)


# Task 1 execution
def task1_hub_bst():

    print("\n========== TASK 1: HUB BST ==========")

    bst = HubBST()

    # Given insertion order
    hub_codes = [
        "CBE", "BLR", "HYD", "CHN", "DEL",
        "GOI", "MAA", "MDU", "MUM", "PUN"
    ]

    print("\nInserting hub codes:")
    print(hub_codes)

    for hub in hub_codes:
        bst.insert(hub)

    # Display sorted hub codes
    print("\nInorder Traversal:")

    bst.inorder(bst.root)

    # Search operation
    search_hub = "MDU"

    print(f"\n\nSearching for {search_hub}:")

    if bst.search(search_hub):
        print("Hub found.")

    else:
        print("Hub not found.")

    # Search for a missing hub
    search_hub = "TRZ"

    print(f"\nSearching for {search_hub}:")

    if bst.search(search_hub):
        print("Hub found.")

    else:
        print("Hub not found.")

    # Tree height
    print("\nTree Height:", bst.height(bst.root))

    print("\nNote:")
    print("Height is measured in edges.")

    print("\nEffect of sorted input:")

    sorted_bst = HubBST()

    sorted_codes = sorted(hub_codes)

    for hub in sorted_codes:
        sorted_bst.insert(hub)

    print("Height after sorted insertion:",
          sorted_bst.height(sorted_bst.root))

    print("Sorted insertion can create a skewed BST.")


# Main program
def main():

    task1_hub_bst()


if __name__ == "__main__":
    main()
