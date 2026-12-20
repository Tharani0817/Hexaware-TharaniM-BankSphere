
# Task 3 - Microservice Deployment Dependencies

## 1. Overview

Implemented a directed graph to model e-commerce
microservice dependencies.

The implementation demonstrates BFS, DFS,
topological sorting and circular dependency detection.

Let:
- V = Number of vertices.
- E = Number of directed edges.

## 2. Time Complexity

| Algorithm | Time Complexity |
|---|---|
| Graph creation | O(V + E) |
| BFS | O(V + E) |
| DFS | O(V + E) |
| Cycle detection | O(V + E) |
| Topological sorting | O(V + E) |

## 3. Space Complexity

| Component | Space Complexity |
|---|---|
| Adjacency list | O(V + E) |
| BFS queue | O(V) |
| DFS visited set | O(V) |
| Cycle detection states | O(V) |
| DFS recursion stack | O(V) |
| Topological result | O(V) |

Overall graph storage: O(V + E).

Auxiliary algorithm space: O(V).

## 4. Algorithm Explanation

### BFS

Breadth-First Search explores neighbouring vertices
level by level.

It uses a queue implemented with collections.deque.

Time: O(V + E).

### DFS

Depth-First Search explores a path deeply before
backtracking.

It uses recursion and a visited set.

Time: O(V + E).

### Topological Sorting

DFS-based topological sorting generates a valid
deployment order for a directed acyclic graph.

A node is appended after all its dependencies
have been processed.

Time: O(V + E).

### Circular Dependency Detection

DFS uses three states:

- 0: Unvisited
- 1: Visiting
- 2: Visited

An edge reaching a currently visiting node indicates
a directed cycle.

Time: O(V + E).

## 5. Algorithm Comparison

| Feature | BFS | DFS |
|---|---|---|
| Traversal | Level by level | Depth first |
| Data structure | Queue | Stack / Recursion |
| Shortest path | Useful for unweighted graphs | Not guaranteed |
| Cycle detection | Possible with additional logic | Natural with DFS states |
| Topological sorting | Kahn's algorithm | DFS postorder |

## 6. Edge Cases

1. Empty graph.
2. Unknown starting service.
3. Service without dependencies.
4. Multiple dependencies.
5. Disconnected graph.
6. Circular dependency.
7. Unknown dependency reference.

## 7. Conclusion

A directed adjacency-list graph is suitable for
representing microservice dependencies.

BFS and DFS support graph traversal.

DFS-based topological sorting provides a valid
dependency-respecting deployment order.

Cycle detection prevents deployment ordering
when circular dependencies exist.
