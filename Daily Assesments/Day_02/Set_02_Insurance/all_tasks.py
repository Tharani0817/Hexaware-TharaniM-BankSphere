
# ============================================================
# HEXAWARE - DAY 02
# SET 02: INSURANCE CLAIMS PROCESSING
# TASK 1: BINARY SEARCH TREE FOR CLAIM IDS
# ============================================================


# A node represents one insurance claim ID
class Node:

    def __init__(self, claim_id):
        self.claim_id = claim_id
        self.left = None
        self.right = None


# Binary Search Tree implementation
class ClaimBST:

    def __init__(self):
        self.root = None

    # Insert a claim ID
    def insert(self, claim_id):

        if self.root is None:
            self.root = Node(claim_id)
            return

        current = self.root

        while True:

            if claim_id < current.claim_id:

                if current.left is None:
                    current.left = Node(claim_id)
                    return

                current = current.left

            elif claim_id > current.claim_id:

                if current.right is None:
                    current.right = Node(claim_id)
                    return

                current = current.right

            else:
                print(f"Duplicate claim ID ignored: {claim_id}")
                return

    # Search for a claim ID
    def search(self, claim_id):

        current = self.root

        while current is not None:

            if claim_id == current.claim_id:
                return True

            elif claim_id < current.claim_id:
                current = current.left

            else:
                current = current.right

        return False

    # Inorder: Left -> Root -> Right
    def inorder(self, node):

        if node is not None:
            self.inorder(node.left)
            print(node.claim_id, end=" ")
            self.inorder(node.right)

    # Preorder: Root -> Left -> Right
    def preorder(self, node):

        if node is not None:
            print(node.claim_id, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    # Postorder: Left -> Right -> Root
    def postorder(self, node):

        if node is not None:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.claim_id, end=" ")


# Task 1 execution
def task1_bst_claims():

    print("\n========== TASK 1: CLAIM BST ==========")

    bst = ClaimBST()

    # Sample insurance claim IDs
    claim_ids = [
        1050, 1020, 1080, 1010, 1030,
        1060, 1090, 1025, 1040, 1070,
        1100, 1005, 1015, 1055, 1085
    ]

    print("\nInserting claim IDs:")

    for claim_id in claim_ids:
        bst.insert(claim_id)

    print(claim_ids)

    # Display tree traversals
    print("\nInorder Traversal:")
    bst.inorder(bst.root)

    print("\n\nPreorder Traversal:")
    bst.preorder(bst.root)

    print("\n\nPostorder Traversal:")
    bst.postorder(bst.root)

    # Search operation
    search_id = 1030

    print(f"\n\nSearching for claim ID {search_id}:")

    if bst.search(search_id):
        print("Claim ID found.")

    else:
        print("Claim ID not found.")

    # Search for a missing claim
    search_id = 9999

    print(f"\nSearching for claim ID {search_id}:")

    if bst.search(search_id):
        print("Claim ID found.")

    else:
        print("Claim ID not found.")


# Main program
def main():

    task1_bst_claims()


if __name__ == "__main__":
    main()
