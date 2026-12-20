
# Hexaware Python Track – Day 08 Assignment

## CTEs, Window Functions and Transactions

### Overview

This assignment demonstrates advanced database concepts using SQL Server 2025 and MongoDB 8.0 through three business case studies.

## Case Studies

### Set 01 – Bank Funds Transfer

Topics:
- SQL transactions
- BEGIN TRANSACTION
- COMMIT and ROLLBACK
- TRY...CATCH and THROW
- SAVEPOINT
- CTE
- ROW_NUMBER()
- LAG()
- READ COMMITTED
- SNAPSHOT isolation
- MongoDB multi-document transactions

### Set 02 – Airline Seat Booking

Topics:
- Atomic seat booking
- Transaction management
- Concurrency control
- READ COMMITTED
- SERIALIZABLE
- RANK()
- DENSE_RANK()
- SUM() OVER
- MongoDB sessions and transactions

### Set 03 – Retail Inventory Reservation

Topics:
- Inventory transactions
- Stock validation
- Correlated subqueries
- Common Table Expressions
- ROW_NUMBER()
- PARTITION BY
- LEAD()
- LAG()
- MongoDB $inc
- Single-document atomic updates

## Project Structure

```text
Day_08_Assignment/
│
├── Set_01_Bank_Funds_Transfer/
│
├── Set_02_Airline_Seat_Booking/
│
├── Set_03_Retail_Inventory/
│
└── README.md
```

## Technologies

- SQL Server 2025
- MongoDB 8.0
- SQL
- MongoDB JavaScript
- Visual Studio Code
- Git and GitHub

## Concepts Covered

- Transaction management
- ACID properties
- COMMIT and ROLLBACK
- SAVEPOINT
- Transaction isolation levels
- Concurrency control
- CTEs
- Window functions
- ROW_NUMBER
- RANK and DENSE_RANK
- LEAD and LAG
- Correlated subqueries
- Running totals
- MongoDB transactions
- Atomic updates

## Execution

Run SQL files using SQL Server Management Studio.

Run MongoDB JavaScript files using mongosh.

MongoDB multi-document transaction examples require a replica set or sharded cluster.

Review note.md and complexity.md inside each case study for technical documentation.

## Learning Outcomes

- Implement reliable database transactions.
- Understand transaction rollback and savepoints.
- Apply SQL transaction isolation.
- Prevent concurrent booking conflicts.
- Use CTEs to organise complex queries.
- Apply ranking and analytical window functions.
- Calculate running totals and monthly sales changes.
- Understand MongoDB transaction management.
- Apply atomic stock updates.

## Conclusion

Day 08 demonstrates practical transaction management, concurrency control, analytical SQL and MongoDB atomic operations through banking, airline and retail business scenarios.
