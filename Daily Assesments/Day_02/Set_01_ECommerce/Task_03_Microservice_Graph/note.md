
# Task 3 - Microservice Deployment Dependencies Using Graphs

## 1. Problem Statement

Model microservice deployment dependencies as a
directed graph.

Perform BFS and DFS traversal, produce a valid
deployment order and detect circular dependencies.

## 2. Objective

- Understand graph data structures.
- Implement directed graphs.
- Learn adjacency lists.
- Implement BFS and DFS.
- Understand topological sorting.
- Detect directed cycles.

## 3. Business Scenario

An e-commerce application contains multiple
microservices.

Some services require other services to be available
before they can be deployed.

The deployment process must respect these dependencies.

## 4. Data Structures Used

- Dictionary: Stores the adjacency list.
- List: Stores dependencies and traversal results.
- Set: Stores visited vertices.
- Deque: Implements the BFS queue.
- Dictionary: Stores DFS visitation states.

## 5. Algorithms Implemented

1. Breadth-First Search.
2. Depth-First Search.
3. DFS-based topological sorting.
4. DFS-based circular dependency detection.

## 6. Graph Representation

An arrow A -> B means A depends on B.

Cart -> Pricing
Pricing -> Inventory
Payment -> Inventory
Order -> Payment
Order -> Notification

Inventory and Notification have no dependencies.

## 7. Implementation Approach

1. Create a DirectedGraph class.
2. Represent dependencies using an adjacency list.
3. Implement BFS using deque.
4. Implement DFS using recursion.
5. Implement cycle detection using three states.
6. Implement DFS-based topological sorting.
7. Generate a valid deployment order.
8. Add a deliberate circular dependency.
9. Verify that the circular dependency is detected.

## 8. Important Python Concepts

- Dictionaries
- Lists
- Sets
- Classes and objects
- Recursion
- Collections.deque
- enumerate()
- Dictionary comprehensions
- Exception handling

## 9. Edge Cases

- Empty graph.
- Unknown service.
- Service with no dependencies.
- Disconnected graph.
- Multiple dependencies.
- Directed cycle.
- Invalid dependency reference.

## 10. Execution Instructions

Run:

python task3.py

Capture actual output:

python task3.py | Tee-Object -FilePath output.txt

## 11. Result and Conclusion

The program models e-commerce microservice dependencies
using a directed graph.

BFS and DFS demonstrate graph traversal.

DFS-based topological sorting produces a valid
deployment order.

DFS cycle detection identifies circular dependencies
and prevents an invalid deployment sequence.
