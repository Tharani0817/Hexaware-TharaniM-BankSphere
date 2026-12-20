
# Set 03 – Telecom Usage and Billing Reporting
## Expected Results

| Report | Expected Output |
|---|---|
| Call minutes per plan | Plan and total call minutes |
| Data limit exceeded | Subscriber and consumed data |
| Monthly revenue | Year, month and paid revenue |
| Overdue invoices | Invoice and overdue days |
| Subscribers without usage | Subscriber details |
| ARPU by circle | Circle and average revenue |
| Plan popularity | Plan and subscriber count |
| Top 10 consumers | Subscriber and total data usage |

## SQL Functions

- CONCAT: Formats invoice numbers.
- RIGHT: Extracts the last invoice characters.
- UPPER: Converts invoice numbers to uppercase.
- DATEDIFF: Calculates days from due date.
- DATEADD: Calculates the overdue cutoff date.
- CASE: Determines invoice status.
- ISNULL: Handles missing usage or revenue values.
- ROUND: Formats ARPU.

## NULL Behaviour

- SUM ignores NULL values.
- AVG ignores NULL values.
- COUNT(column) ignores NULL values.
- A LEFT JOIN preserves subscribers with no usage.
- SUM and AVG can return NULL when no non-NULL values exist in a group.

## MongoDB Pipelines

1. Hourly usage: Groups usage by hour and calculates total data.
2. Average session length: Calculates average session duration.
3. Busiest cell tower: Counts events per tower and returns the highest.

## Conclusion

The telecom case study demonstrates billing analytics, usage reporting, NULL handling and MongoDB event aggregation.
