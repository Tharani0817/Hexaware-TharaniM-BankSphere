
# Set 01 – Retail Sales Reporting
## Expected Results

The following describes the expected output columns and behaviour.
Actual numerical results depend on the dataset.

| Report | Expected Output |
|---|---|
| Top 5 products | Product ID, name and revenue, maximum five rows |
| Monthly sales | Year, month and total revenue |
| Customers with more than 3 orders | Customer details and order count |
| Average basket value per city | City and average order value |
| Orders without payment | Orders without a matching Paid status |
| Customers without orders | Customer details |
| Category revenue share | Category, revenue and percentage |
| Highest sales day | Date and daily revenue |

## SQL Functions

- UPPER: Converts customer names to uppercase.
- CONCAT: Combines customer information.
- DATEDIFF: Calculates days since an order.
- FORMAT: Formats order dates.
- ROUND: Rounds monetary values.

## NULL Behaviour

| Function | Behaviour |
|---|---|
| COUNT(*) | Counts all rows, including rows containing NULL values |
| COUNT(column) | Counts only non-NULL values in that column |
| AVG(column) | Ignores NULL values |

For example, values 100, 200 and NULL:

- COUNT(*) = 3
- COUNT(unit_price) = 2
- AVG(unit_price) = 150

Replacing NULL with zero changes the average to approximately 100.

## MongoDB Pipelines

1. Month-wise sales: Groups revenue by year and month.
2. Top products: Groups revenue by product and returns the highest five.
3. Average basket value: Calculates each order total and averages totals by city.

## Conclusion

Eight SQL reports and three MongoDB aggregation pipelines cover the retail sales reporting requirements.
