
# Set 03 – Retail Returns Expected Results

| Query | Expected Result |
|---|---|
| Q1 | Products with return rate greater than 10% |
| Q2 | Customers with returns but no refund |
| Q3 | Stores ranked by refund value |
| Q4 | Employees and their managers |
| Q5 | Products that have been returned |
| Q6 | Products never returned |
| Q7 | Stores exceeding at least one other store's refund total in their region |
| Q8 | Stores exceeding every other store's refund total in their region |
| Q9 | Customers with returns |
| Q10 | Customers without returns |

## NULL Pitfall

NOT IN can be affected by NULL values in the subquery.

NOT EXISTS provides a safer alternative for checking the absence of matching records.

## ANY and ALL

- ANY: Greater than at least one other store in the same region.
- ALL: Greater than every other store in the same region.

## Nested Queries

1. Products exceeding average product return quantity.
2. Stores exceeding average store refund value.

## MongoDB

1. Returns with customer and feedback documents.
2. Returns with refund documents.
3. Product-level feedback and average ratings.

## Conclusion

The case study demonstrates advanced SQL filtering and MongoDB lookup operations.
