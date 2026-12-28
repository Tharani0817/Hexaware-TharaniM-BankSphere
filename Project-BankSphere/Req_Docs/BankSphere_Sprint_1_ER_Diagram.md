# BankSphere – Sprint 1 ER Diagram

## Entity Relationship Diagram

```mermaid
erDiagram
    CUSTOMER ||--o{ ACCOUNT : owns
    ACCOUNT ||--o{ TRANSACTION : records
    ACCOUNT ||--o{ CARD : has
    TRANSACTION ||--o{ FRAUDFLAG : generates

    CUSTOMER {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        varchar NationalID UK
    }

    ACCOUNT {
        int AccountID PK
        int CustomerID FK
        varchar AccountType
        decimal Balance
        date OpenedDate
        varchar Status
    }

    TRANSACTION {
        int TransactionID PK
        int AccountID FK
        varchar TransactionType
        decimal Amount
        datetime TransactionDate
        int RelatedAccountID
    }

    BRANCH {
        int BranchID PK
        varchar BranchName
        varchar City
    }

    CARD {
        int CardID PK
        int AccountID FK
        varchar CardNumberMasked
        date ExpiryDate
        varchar Status
    }

    FRAUDFLAG {
        int FlagID PK
        int TransactionID FK
        varchar Reason
        datetime FlaggedOn
        boolean Reviewed
    }
```

## Relationship explanation

| Relationship | Cardinality | Foreign key |
|---|---|---|
| Customer → Account | One-to-many | Account.CustomerID |
| Account → Transaction | One-to-many | Transaction.AccountID |
| Account → Card | One-to-many | Card.AccountID |
| Transaction → FraudFlag | One-to-many | FraudFlag.TransactionID |

**Important:** Branch is an independent entity in the supplied case-study schema. The document does not define a BranchID column or a Branch-to-Account foreign key, so no relationship is drawn for Branch. `RelatedAccountID` is optional and is not explicitly specified as a foreign key.

## Sprint 1 checklist

- [x] Create BankSphereDB database.
- [x] Create all six tables.
- [x] Define primary keys, foreign keys, unique constraints, check constraints and defaults.
- [x] Insert at least 10 sample rows into every table.
- [ ] Run and verify all scripts in MySQL 8.
- [ ] Test valid and invalid values for UNIQUE, CHECK, DEFAULT and FOREIGN KEY constraints.
- [ ] Save the ER diagram and SQL scripts in the project repository.
