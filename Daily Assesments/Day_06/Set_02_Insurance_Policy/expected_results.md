
# Set 02 – Insurance Policy Reporting
## Expected Results

| Report | Expected Output |
|---|---|
| Expiring policies | Policies expiring within 30 days |
| Premium per product | Product name and collected premium |
| Multiple active policies | Customers with more than one active policy |
| Claim ratio | Product, claim total and claim percentage |
| Policies without claims | Policies without matching claims |
| Average premium by age band | Age band and average premium |
| Monthly new policies | Year, month and policy count |
| Top 5 agents | Agent name and collected premium |

## SQL Functions

- DATEADD: Adds an interval to a date.
- DATEDIFF: Calculates date differences.
- CASE: Classifies policy age.
- UPPER: Converts policy numbers to uppercase.
- CONCAT: Combines strings.
- RIGHT: Extracts the last characters.

## WHERE vs HAVING

WHERE filters individual records before grouping.

HAVING filters aggregated groups after GROUP BY.

Example:
- WHERE status = 'Active'
- HAVING SUM(premium_amount) > 10000

## MongoDB Results

1. Claims per status: Status and claim count.
2. Average settlement time: Average days between claim and settlement.
3. Top three damage categories: Three categories with the highest claim counts.

## Conclusion

The case study demonstrates insurance reporting using SQL aggregation, date functions, conditional expressions and MongoDB pipelines.
