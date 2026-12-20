
"""
Hexaware Python Training - Day 2
Set 1: E-Commerce Catalogue and Traffic Analysis
Task 3: Microservice Deployment Dependencies

Concepts:
1. Directed Graph
2. Adjacency List
3. BFS
4. DFS
5. Topological Sorting
6. Circular Dependency Detection
"""

from collections import deque


class DirectedGraph:
    """Represents a directed graph using an adjacency list."""

    def __init__(self, graph):
        if not isinstance(graph, dict):
            raise TypeError("Graph must be a dictionary.")

        self.graph = {}

        # Validate and copy the graph.
        for node, dependencies in graph.items():

            if not isinstance(node, str) or not node.strip():
                raise ValueError("Graph nodes must be non-empty strings.")

            if not isinstance(dependencies, list):
                raise TypeError("Dependencies must be stored in lists.")

            self.graph[node] = list(dependencies)

        # Ensure every dependency exists as a graph node.
        for node, dependencies in self.graph.items():
            for dependency in dependencies:
                if dependency not in self.graph:
                    raise ValueError(
                        f"Unknown dependency '{dependency}' for '{node}'."
                    )

    def display_graph(self):
        """Display the adjacency list."""

        print("\nMICROSERVICE DEPENDENCY GRAPH")
        print("-" * 45)

        for service, dependencies in self.graph.items():

            if dependencies:
                print(f"{service} -> {', '.join(dependencies)}")
            else:
                print(f"{service} -> No dependencies")

    def bfs(self, start):
        """
        Breadth-First Search.

        Traverses dependency nodes level by level.
        """

        if start not in self.graph:
            raise ValueError(f"Service '{start}' does not exist.")

        visited = set()
        queue = deque([start])
        visited.add(start)

        result = []

        while queue:

            current = queue.popleft()
            result.append(current)

            for neighbour in self.graph[current]:

                if neighbour not in visited:
                    visited.add(neighbour)
                    queue.append(neighbour)

        return result

    def dfs(self, start):
        """
        Depth-First Search.

        Explores each dependency path deeply
        before backtracking.
        """

        if start not in self.graph:
            raise ValueError(f"Service '{start}' does not exist.")

        visited = set()
        result = []

        def dfs_recursive(current):

            visited.add(current)
            result.append(current)

            for neighbour in self.graph[current]:

                if neighbour not in visited:
                    dfs_recursive(neighbour)

        dfs_recursive(start)

        return result

    def has_cycle(self):
        """
        Detect a directed cycle using DFS.

        State:
        0 = Unvisited
        1 = Visiting
        2 = Visited
        """

        state = {node: 0 for node in self.graph}

        def detect(current):

            state[current] = 1

            for neighbour in self.graph[current]:

                # A back edge to a visiting node means a cycle.
                if state[neighbour] == 1:
                    return True

                if state[neighbour] == 0:
                    if detect(neighbour):
                        return True

            state[current] = 2
            return False

        for node in self.graph:

            if state[node] == 0:
                if detect(node):
                    return True

        return False

    def topological_sort(self):
        """
        Generate deployment order using DFS.

        Each service is appended only after all its
        dependencies have been processed.
        """

        state = {node: 0 for node in self.graph}

        deployment_order = []
        path = []

        def visit(current):

            state[current] = 1
            path.append(current)

            for neighbour in self.graph[current]:

                if state[neighbour] == 1:
                    cycle_start = path.index(neighbour)
                    cycle = path[cycle_start:] + [neighbour]

                    raise ValueError(
                        "Circular dependency detected: "
                        + " -> ".join(cycle)
                    )

                if state[neighbour] == 0:
                    visit(neighbour)

            path.pop()

            state[current] = 2

            # Append after processing dependencies.
            deployment_order.append(current)

        for node in self.graph:

            if state[node] == 0:
                visit(node)

        return deployment_order


def main():
    """Execute the microservice dependency demonstration."""

    # A -> B means A depends on B.
    dependencies = {
        "Cart": ["Pricing"],
        "Pricing": ["Inventory"],
        "Inventory": [],
        "Payment": ["Inventory"],
        "Order": ["Payment", "Notification"],
        "Notification": []
    }

    try:
        graph = DirectedGraph(dependencies)

        print("=" * 60)
        print("E-COMMERCE MICROSERVICE DEPENDENCY ANALYSIS")
        print("=" * 60)

        # Display graph.
        graph.display_graph()

        # BFS demonstration.
        print("\nBREADTH-FIRST SEARCH (BFS)")
        print("-" * 45)

        bfs_result = graph.bfs("Cart")
        print("Starting from Cart:", " -> ".join(bfs_result))

        # DFS demonstration.
        print("\nDEPTH-FIRST SEARCH (DFS)")
        print("-" * 45)

        dfs_result = graph.dfs("Cart")
        print("Starting from Cart:", " -> ".join(dfs_result))

        # Topological sorting.
        print("\nVALID DEPLOYMENT ORDER")
        print("-" * 45)

        deployment_order = graph.topological_sort()

        for position, service in enumerate(
            deployment_order, start=1
        ):
            print(f"{position}. Deploy {service}")

        # Cycle detection in original graph.
        print("\nCYCLE DETECTION")
        print("-" * 45)

        if graph.has_cycle():
            print("Original graph contains a circular dependency.")
        else:
            print("Original graph has no circular dependency.")

        # Create a separate graph with a deliberate cycle.
        circular_dependencies = {
            service: list(items)
            for service, items in dependencies.items()
        }

        # Inventory now depends on Cart.
        circular_dependencies["Inventory"].append("Cart")

        circular_graph = DirectedGraph(circular_dependencies)

        print("\nTesting a graph with an intentional cycle:")

        if circular_graph.has_cycle():
            print("Circular dependency detected successfully.")
        else:
            print("No circular dependency found.")

        # Demonstrate why deployment order cannot be generated
        # when a cycle exists.
        try:
            circular_graph.topological_sort()

        except ValueError as error:
            print("Deployment blocked:", error)

        print("\n" + "=" * 60)
        print("TASK 3 EXECUTION COMPLETED")
        print("=" * 60)

    except (ValueError, TypeError) as error:
        print(f"Error: {error}")


if __name__ == "__main__":
    main()
