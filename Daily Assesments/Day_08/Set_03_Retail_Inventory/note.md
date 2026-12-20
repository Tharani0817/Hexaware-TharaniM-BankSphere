
# Set 03 – Retail Inventory Reservation

## Objective

Reserve inventory safely when customers place orders.

## Task 1 – Atomic Reservation

Implemented:
- Stock validation
- Stock decrement
- Order insertion
- Order-line insertion
- Transaction commit
- Transaction rollback
- Error handling

Insufficient stock causes the complete transaction to roll back.

## Task 2 – Correlated Subquery

Finds products whose stock is below the average stock of products in the same category.

The inner query references the outer product's category_id.

## Task 3 – CTE and ROW_NUMBER

Products are ranked by quantity sold within each category.

PARTITION BY resets ranking for every category.

Only the first three products are displayed.

## Task 4 – LEAD and LAG

LAG retrieves the previous month's sales.

LEAD retrieves the next month's sales.

The monthly difference is calculated using current sales minus previous sales.

## Task 5 – MongoDB Atomicity

### Single-document atomic update

Suitable when the reservation only changes the stock quantity in one product document.

### Multi-document transaction

Required when stock updates, order insertion and order-line insertion must succeed or fail together across different documents.

### $inc

Atomically increments or decrements a numeric field.

A conditional filter ensures that sufficient stock exists before decrementing.

## Conclusion

This case study demonstrates inventory consistency, correlated subqueries, product ranking and MongoDB atomic updates.
