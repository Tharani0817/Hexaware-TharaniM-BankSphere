
# Set 02 – Bank Loan Portfolio

## Objective

Analyse loans, customers, branches, repayments and guarantors.

## Task 1 – Ten Business Queries

1. Loans overdue by more than three instalments.
2. Customers with loans in multiple branches.
3. Guarantors and borrowers using self joins.
4. Branches without loans.
5. Customers with exposure above branch average.
6. Customers with loans but no repayment in the last 60 days.
7. Branches whose maximum loan exceeds bank-wide average branch maximum.
8. Customers with loans above overall average.
9. Branches with loans.
10. Loans with their latest repayment.

## Task 2 – Subqueries

### Correlated
The inner query references the outer query.

Example: Compare loan amount against the average loan amount for the same branch.

### Uncorrelated
The inner query executes independently.

Example: Compare loan amount against the overall average.

## Task 3 – EXISTS and NOT EXISTS

EXISTS checks whether a matching record exists.

NOT EXISTS checks whether a matching record does not exist.

Used to find customers with loans but no repayment during the previous 60 days.

## Task 4 – Nested Subquery

Finds branch maximum loans exceeding the bank-wide average of branch maximum loans.

## Task 5 – MongoDB

- Loans with customer details.
- Loans with repayments.
- Latest repayment for every loan.

## Conclusion

Demonstrates advanced loan analysis using correlated queries, nested queries and MongoDB lookups.
