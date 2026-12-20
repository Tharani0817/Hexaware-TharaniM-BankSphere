
# Set 02 – Bank Branch Accounts and Customer Activity

## 1. Overview

This case study develops a bank branch account management database using SQL Server and MongoDB.

## 2. Task 1 – Normalisation to 3NF/BCNF

### Objective
Normalise the original bank spreadsheet and identify candidate and composite keys.

### Tables Designed
1. Customer
2. RelationshipManager
3. Branch
4. Account

### Candidate Keys
- Customer: customer_id, email
- RelationshipManager: manager_id, manager_phone
- Branch: branch_id
- Account: account_id, account_number

### Composite Candidate Key
(customer_id, account_type, branch_id)

This assumes a customer cannot hold two accounts of the same type at the same branch.

### Anomalies
- Insertion anomaly: Cannot independently store account information without a customer.
- Update anomaly: Customer address repeated across accounts can become inconsistent.
- Deletion anomaly: Deleting an account could accidentally remove customer information in a denormalised design.

## 3. Task 2 – SQL Server Database Creation

Database: BankAccountsDB

Tables:
- Customer
- RelationshipManager
- Branch
- Account

Constraints implemented:
- IDENTITY primary keys
- Foreign keys
- UNIQUE account numbers
- CHECK balance >= 0
- CHECK account types
- Cascading key updates
- Restricted deletion of referenced customers and branches

### Referential Integrity
Customer and branch records cannot be deleted while dependent accounts exist.

## 4. Task 3 – DROP, TRUNCATE and DELETE

### DELETE
- Removes selected rows.
- Supports WHERE.
- Can be rolled back inside a transaction.
- Does not reset the identity counter.

### TRUNCATE
- Removes all rows.
- Does not support WHERE.
- Can be rolled back inside a SQL Server transaction.
- Resets the identity counter when committed.

### DROP
- Removes the entire table structure and its data.
- Can be rolled back inside a SQL Server transaction.
- Removes the identity definition with the table.

### Identity and Rollback
Identity values consumed by inserts are not rolled back. Gaps can occur even when a transaction is rolled back.

## 5. Task 4 – Data Operations

Implemented:
- INSERT customer records
- INSERT relationship managers
- INSERT branch records
- INSERT account records
- UPDATE account balance
- DELETE a temporary customer
- WHERE with AND
- WHERE with OR
- WHERE with IN
- WHERE with BETWEEN

Also retrieved accounts opened during October–December 2026 with balances above the selected threshold.

## 6. Task 5 – MongoDB Customer Activity

Collection: customer_activity

Collection type: Capped collection

Inserted 20 activity documents.

Activity types:
- Login
- Logout
- Transfer

Retrieved the latest five login events for customer ID 1 using find(), sort() and limit().

## 7. Why MongoDB for Activity Logs?

Activity logs contain variable event details and are naturally represented as documents. MongoDB capped collections provide bounded storage and automatic retention of newer records.

## 8. Conclusion

This case study demonstrates database normalisation, candidate keys, SQL Server constraints, DDL operations, DML queries and MongoDB capped collections.
