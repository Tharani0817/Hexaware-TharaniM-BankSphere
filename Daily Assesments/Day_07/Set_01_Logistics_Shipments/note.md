
# Set 01 – Logistics Shipment Analysis

## Objective

Analyse logistics shipments using SQL joins, subqueries and MongoDB lookups.

## Task 1 – Ten Business Queries

Implemented:
1. Delayed shipments with carrier details.
2. Hubs without outbound shipments.
3. Employees and supervisors.
4. Full outer join between hubs and shipments.
5. Customers shipping to every hub.
6. Carriers with above-average delay.
7. Shipments with cost greater than all costs from a selected hub.
8. Customers with delivered shipments.
9. Customer subquery rewritten as JOIN.
10. Carrier delay comparison using JOIN.

## Task 2 – Subqueries

- IN
- EXISTS
- ANY
- ALL
- NOT EXISTS

## Task 3 – Subquery and JOIN Comparison

IN and EXISTS can express matching-record requirements.

JOIN is often easier to read when related columns from multiple tables are required.

EXISTS is particularly useful when only the presence of a related record matters.

JOIN may produce duplicates in one-to-many relationships, requiring DISTINCT or aggregation.

## Task 4 – Nested Subquery

Finds the second-highest distinct shipping cost for each hub.

## Task 5 – MongoDB

Three $lookup pipelines:
- Shipments with delivery events.
- Customers with shipments.
- Carriers with delay statistics.

## Embedding vs Lookup

Embedding is suitable when related information is small, frequently retrieved together and has a manageable update pattern.

$lookup is suitable when related information is independently maintained or shared across multiple documents.

## Conclusion

This case study demonstrates relational joins, advanced subqueries and MongoDB document relationships.
