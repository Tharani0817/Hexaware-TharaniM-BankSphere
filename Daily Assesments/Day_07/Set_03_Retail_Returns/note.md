
# Set 03 – Retail Returns and Refunds

## Objective

Analyse product returns, refunds, customers, stores and employee reporting relationships.

## Task 1 – Ten Business Queries

1. Products with return rates above 10%.
2. Customers with returns but no refund.
3. Stores with the highest refund values.
4. Employees and their managers.
5. Products with returns using IN.
6. Products without returns using NOT IN.
7. Stores with higher refunds than ANY other store in their region.
8. Stores with higher refunds than ALL other stores in their region.
9. Customers with returns using EXISTS.
10. Customers without returns using NOT EXISTS.

## Task 2 – NOT IN NULL Pitfall

NOT IN can return unexpected results when its subquery contains NULL.

NOT EXISTS avoids this issue by testing for matching rows.

## Task 3 – ANY and ALL

ANY means at least one comparison must be true.

ALL means every comparison must be true.

The queries compare store refund values within the same region.

## Task 4 – Nested Subqueries

1. Products with returns above average product return quantity.
2. Stores with refunds above average store refund value.

## Task 5 – MongoDB

- Returns with customer and feedback information.
- Returns with refund information.
- Feedback grouped by product.

## SQL Joins vs MongoDB Lookups

SQL JOINs combine relational table records.

MongoDB $lookup combines documents from separate collections.

Both support related-record retrieval, but MongoDB returns associated data as document arrays unless unwound.

## Conclusion

The case study demonstrates retail return analytics, subqueries, NULL-safe filtering and MongoDB document relationships.
