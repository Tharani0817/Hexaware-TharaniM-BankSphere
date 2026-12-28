# BankSphere – Sprint 1 Checklist
## Database Design and Verification

| Project detail | Information |
|---|---|
| Project | BankSphere – Digital Banking Platform |
| Sprint | Sprint 1 – Database |
| Duration | Days 1–2 (as per case study) |
| Programming track | Python |
| Database | MySQL 8 |
| Database name | BankSphereDB |
| Sprint goal | Design, create and verify the database schema and sample data. |

---

## 1. Sprint Objective

Design and implement the BankSphere relational database with six entities, the required relationships, primary keys, foreign keys and constraints. Insert at least 10 sample records into every table and verify that valid data is accepted and invalid data is rejected.

## 2. Task-wise Checklist

| Task ID | Activity | Expected deliverable | Completion |
|---|---|---|---|
| S1-T1 | Set up repository and project | Git repository and prescribed project folders | ☐ |
| S1-T2 | Design the ER diagram | ER diagram containing six entities and four relationships | ☐ |
| S1-T3 | Write DDL scripts | Six CREATE TABLE statements with keys and constraints | ☐ |
| S1-T4 | Insert sample data | At least 10 valid records in each table | ☐ |
| S1-T5 | Verify the schema | Successful valid tests and rejected invalid tests for constraints | ☐ |
| S1-T6 | Sprint review | Demonstration, Git commit and `sprint-1` tag | ☐ |

## 3. Database Tables Checklist

| No. | Table | Primary key | Required foreign key | 10+ sample rows |
|---:|---|---|---|---|
| 1 | Customer | CustomerID | — | ☐ |
| 2 | Account | AccountID | CustomerID → Customer | ☐ |
| 3 | Transaction | TransactionID | AccountID → Account | ☐ |
| 4 | Branch | BranchID | — | ☐ |
| 5 | Card | CardID | AccountID → Account | ☐ |
| 6 | FraudFlag | FlagID | TransactionID → Transaction | ☐ |

**Relationship note:** Branch is independent in the supplied schema. The case study does not specify a BranchID foreign key in Account. `RelatedAccountID` is an optional Transaction attribute and is not explicitly defined as a foreign key.

## 4. Constraint Verification Checklist

Run each test individually. Use a test record that does not conflict with existing sample data.

| No. | Constraint | Valid test | Invalid test | Expected result | Verified |
|---:|---|---|---|---|---|
| 1 | UNIQUE – Email | Insert a new unique email | Insert an existing email | Duplicate rejected | ☐ |
| 2 | UNIQUE – NationalID | Insert a new unique NationalID | Insert an existing NationalID | Duplicate rejected | ☐ |
| 3 | CHECK – Balance | Insert balance `1000.00` | Insert balance `-100.00` | Negative balance rejected | ☐ |
| 4 | CHECK – Amount | Insert amount `100.00` | Insert amount `0.00` | Zero or negative amount rejected | ☐ |
| 5 | DEFAULT – Account Status | Omit Status during insert | — | Status becomes `Active` | ☐ |
| 6 | DEFAULT – FraudFlag Reviewed | Omit Reviewed during insert | — | Reviewed becomes `FALSE` | ☐ |
| 7 | FOREIGN KEY – Account | Use an existing CustomerID | Use a non-existing CustomerID | Invalid reference rejected | ☐ |
| 8 | FOREIGN KEY – Transaction | Use an existing AccountID | Use a non-existing AccountID | Invalid reference rejected | ☐ |
| 9 | FOREIGN KEY – Card | Use an existing AccountID | Use a non-existing AccountID | Invalid reference rejected | ☐ |
| 10 | FOREIGN KEY – FraudFlag | Use an existing TransactionID | Use a non-existing TransactionID | Invalid reference rejected | ☐ |

## 5. SQL Execution and Validation

| No. | Verification activity | Expected result | Verified |
|---:|---|---|---|
| 1 | Create `BankSphereDB` | Database is created successfully | ☐ |
| 2 | Execute all six CREATE TABLE statements | All six tables are created | ☐ |
| 3 | Check primary keys | Every table has its specified primary key | ☐ |
| 4 | Check foreign keys | All four specified relationships are enforced | ☐ |
| 5 | Insert sample data | At least 10 rows in every table | ☐ |
| 6 | Run `SELECT *` on all tables | Records are displayed correctly | ☐ |
| 7 | Run row-count queries | Every table has at least 10 records | ☐ |
| 8 | Execute constraint tests | Valid inputs succeed and invalid inputs fail | ☐ |
| 9 | Re-run important SELECT queries | Data and relationships are correct | ☐ |

## 6. Sprint 1 File Checklist

| File | Purpose | Status |
|---|---|---|
| `README.md` | Overall project explanation and instructions | Prepared |
| `docs/ER_Diagram.md` | Entity relationship diagram | Prepared |
| `docs/Sprint_1_Checklist.md` | Sprint 1 task and verification tracker | This document |
| `sql/01_schema_and_sample_data.sql` | Database, tables, constraints and sample data | Prepared |
| `sql/02_queries_and_expected_answers.sql` | SQL practice queries and expected results | Prepared |

## 7. Definition of Done

Sprint 1 can be marked complete when all the following conditions are met:

- [ ] All six tables are created successfully in MySQL 8.
- [ ] The ER diagram correctly represents all six entities and four specified relationships.
- [ ] Primary keys and foreign keys are verified.
- [ ] UNIQUE, CHECK and DEFAULT constraints work as expected.
- [ ] Every table contains at least 10 valid sample records.
- [ ] Valid and invalid constraint test cases have been executed and recorded.
- [ ] SQL scripts execute without unexpected errors.
- [ ] The database structure and sample data are demonstrated to the trainer.
- [ ] Changes are committed to Git and tagged as `sprint-1`.

## 8. Sprint Review Notes

| Review item | Notes |
|---|---|
| Work completed | To be updated after verification |
| Issues encountered | To be updated |
| Fixes applied | To be updated |
| Trainer feedback | To be updated |
| Next sprint preparation | Begin Sprint 2 – Object-Oriented Programming |

---

**Sprint 1 outcome:** A verified MySQL database for BankSphere, ready to support the Python entity classes and business logic developed in Sprint 2.

**Important:** “Prepared” means the scripts or documentation have been written. Mark a verification checkbox complete only after running the relevant test successfully in MySQL.
