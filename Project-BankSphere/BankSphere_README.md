# BankSphere – Digital Banking Platform

A console-based digital banking application developed in Python for the Hexaware BankSphere case study.

> **Current milestone:** Sprint 1 – Database Design  
> **Database:** MySQL 8  
> **Application track:** Python

---

## 1. Project Overview

BankSphere is a digital banking platform for a retail bank. It is designed to manage customers and their bank accounts, process deposits, withdrawals and transfers, manage payment cards, identify suspicious transaction activity, and generate banking reports.

The application will be developed as a **menu-driven console application**. A web page, REST API or graphical user interface is not required by the case study.

## 2. Problem Statement – What are we building?

| Banking requirement | What BankSphere must do |
|---|---|
| Customer management | Register, view, update and delete customer details while maintaining a unique National ID. |
| Account management | Open Savings and Checking accounts; freeze or close accounts. |
| Deposit | Add money to an account and record the transaction. |
| Withdrawal | Validate the available balance before deducting money. |
| Transfer | Transfer money between two different accounts with balance validation. |
| Savings account | Apply monthly interest using a valid interest rate. |
| Checking account | Allow an overdraft only within the configured overdraft limit. |
| Card management | Issue, block and expire cards. Blocked or expired cards must not authorize transactions. |
| Fraud detection | Identify suspicious patterns such as rapid repeated transfers and create flags for manual review. |
| Reporting | Generate account statements, monthly transaction volume, top-spending-customer reports and unreviewed fraud-flag reports. |

## 3. Technology Stack

| Layer | Technology |
|---|---|
| Programming language | Python |
| Database | MySQL 8 |
| Database connectivity | MySQL Connector/Python |
| Database query approach | Parameterized SQL queries |
| Testing | `unittest` or `pytest` |
| Version control | Git and GitHub |
| Application type | Menu-driven console application |

## 4. Database Design

Database name: **BankSphereDB**

The case study defines six database entities.

| Table | Purpose | Primary key |
|---|---|---|
| Customer | Stores customer identity and contact details. | CustomerID |
| Account | Stores Savings and Checking account details and balances. | AccountID |
| Transaction | Stores deposits, withdrawals and transfers. | TransactionID |
| Branch | Stores bank branch name and city. | BranchID |
| Card | Stores masked card details, expiry date and status. | CardID |
| FraudFlag | Stores suspicious-transaction alerts and review status. | FlagID |

### 4.1 Table relationships

| Parent table | Child table | Relationship | Foreign key |
|---|---|---|---|
| Customer | Account | One customer can have many accounts. | Account.CustomerID |
| Account | Transaction | One account can have many transactions. | Transaction.AccountID |
| Account | Card | One account can have many cards. | Card.AccountID |
| Transaction | FraudFlag | One transaction can have many fraud flags. | FraudFlag.TransactionID |

**Schema note:** Branch is an independent table in the supplied case-study schema. The case study does not specify a BranchID column in Account, so no Branch–Account relationship is added. `RelatedAccountID` is an optional attribute for transfer transactions; the case study does not explicitly define it as a foreign key.

See `docs/ER_Diagram.md` for the ER diagram.

## 5. Important Database Constraints

| Constraint | Applied to | Purpose |
|---|---|---|
| Primary Key | Every table | Uniquely identifies each row. |
| Foreign Key | Account, Transaction, Card, FraudFlag | Maintains valid relationships between tables. |
| UNIQUE | Customer.Email, Customer.NationalID | Prevents duplicate customer email and National ID values. |
| CHECK | Account.Balance | Ensures account balance is not negative. |
| CHECK | Transaction.Amount | Ensures transaction amount is greater than zero. |
| DEFAULT | Account.Status | Sets a new account status to `Active` when omitted. |
| DEFAULT | FraudFlag.Reviewed | Sets a new fraud flag to `FALSE` when omitted. |

## 6. Sprint Plan

| Sprint | Focus | Main deliverables |
|---|---|---|
| Sprint 1 | Database design | ER diagram, six SQL tables, constraints, sample data and schema verification. |
| Sprint 2 | Object-oriented programming | Entity classes, inheritance, interfaces, business rules and console domain demo. |
| Sprint 3 | Advanced programming | Service interfaces, custom exceptions, collection-based services and ReportGenerator. |
| Sprint 4 | Connectivity and integration | Database implementations, menu-driven MainModule, unit tests, README and final demo. |

## 7. Sprint 1 – Database Deliverables

| Task | Deliverable | Status |
|---|---|---|
| S1-T1 | Git repository and project folder structure | To verify |
| S1-T2 | ER diagram containing six entities and four relationships | Prepared |
| S1-T3 | DDL scripts with primary keys, foreign keys and constraints | Prepared |
| S1-T4 | At least 10 sample rows in each of the six tables | Prepared |
| S1-T5 | Valid and invalid tests for UNIQUE, CHECK, DEFAULT and FOREIGN KEY constraints | Pending execution |
| S1-T6 | Sprint review, commit and `sprint-1` tag | Pending |

## 8. How to Set Up and Run Sprint 1

1. Install and open MySQL 8 / MySQL Workbench.
2. Open `sql/01_schema_and_sample_data.sql`.
3. Execute the script to create `BankSphereDB`, all six tables and sample records.
4. Confirm that every table contains at least 10 rows.
5. Open `sql/02_queries_and_expected_answers.sql`.
6. Execute the practice queries and compare the results with the comments.
7. Perform the constraint tests listed in Section 9.
8. Save the ER diagram and commit the Sprint 1 files to Git.

## 9. Sprint 1 Verification Checklist

| Test | Valid test | Invalid test | Expected result |
|---|---|---|---|
| UNIQUE – Email | Insert a new, unused email. | Insert an existing email. | Valid insert succeeds; duplicate is rejected. |
| UNIQUE – NationalID | Insert a new, unused National ID. | Insert an existing National ID. | Valid insert succeeds; duplicate is rejected. |
| CHECK – Balance | Insert an account with balance `1000.00`. | Insert an account with balance `-100.00`. | Valid value succeeds; negative value is rejected. |
| CHECK – Amount | Insert a transaction with amount `100.00`. | Insert a transaction with amount `0.00`. | Positive value succeeds; zero is rejected. |
| DEFAULT – Account Status | Insert an account without specifying Status. | Not applicable. | Status becomes `Active`. |
| DEFAULT – Reviewed | Insert a fraud flag without specifying Reviewed. | Not applicable. | Reviewed becomes `FALSE`. |
| FOREIGN KEY – Account | Use an existing CustomerID. | Use a non-existing CustomerID. | Valid reference succeeds; invalid reference is rejected. |
| FOREIGN KEY – Transaction | Use an existing AccountID. | Use a non-existing AccountID. | Valid reference succeeds; invalid reference is rejected. |

Run invalid tests individually and check the database error message. Do not use production data for these tests.

## 10. Planned Project Structure

```text
BankSphere/
|
|-- README.md
|-- docs/
|   |-- ER_Diagram.md
|   |-- Sprint_1_Checklist.md
|
|-- sql/
|   |-- 01_schema_and_sample_data.sql
|   |-- 02_queries_and_expected_answers.sql
|
|-- entity/
|-- dao/
|-- service/
|-- exception/
|-- util/
|-- main/
|-- tests/
|
|-- requirements.txt
|-- .gitignore
```

The Python application folders will be populated as the corresponding sprints are completed. Keep database scripts and project documentation separate from application source code.

## 11. Security and Data Handling Notes

- Store only masked payment-card numbers; never store full card numbers.
- Use parameterized SQL queries to reduce SQL injection risk.
- Validate account status and available balance before processing transactions.
- Do not allow blocked or expired cards to authorize transactions.
- Keep fraud flags available for manual review.
- Use fictional sample customer data during development.

## 12. Final Submission

The case study requires submission as either a single ZIP file or a GitHub repository link shared with the trainer and Hexavarsity. The final application must follow the prescribed layered structure and include the required implementation and unit tests.

---

**Project:** BankSphere – Digital Banking Platform  
**Training track:** Python  
**Database:** MySQL 8  
**Current milestone:** Sprint 1 – Database Design
