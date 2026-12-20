
# Set 02 – Bank Loan Expected Results

| Query | Expected Result |
|---|---|
| Q1 | Loans with more than three overdue instalments |
| Q2 | Customers having loans in multiple branches |
| Q3 | Guarantor and borrower names |
| Q4 | Branches with no loans |
| Q5 | Customers exceeding the branch exposure benchmark |
| Q6 | Customers with loans but no repayment in 60 days |
| Q7 | Branches exceeding the bank-wide branch maximum average |
| Q8 | Customers with loans above overall average |
| Q9 | Branches with loans |
| Q10 | Most recent repayment information per loan |

## Correlated Subquery
Compares a loan with the average loan value in its own branch.

## Uncorrelated Subquery
Compares loans with the bank-wide average loan amount.

## MongoDB Results

1. Loan and customer details.
2. Loan and repayment details.
3. Latest repayment for each loan.

## Conclusion

The queries provide loan exposure, repayment and branch-level analysis.
