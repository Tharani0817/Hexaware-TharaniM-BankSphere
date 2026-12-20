
# Set 02 – Bank Database ER Diagram

```mermaid
erDiagram

    CUSTOMER ||--o{ ACCOUNT : owns

    BRANCH ||--o{ ACCOUNT : maintains

    RELATIONSHIP_MANAGER ||--o{ BRANCH : manages

    CUSTOMER {
        int customer_id PK
        string customer_name
        string address
        string email UK
    }

    RELATIONSHIP_MANAGER {
        int manager_id PK
        string manager_name
        string manager_phone UK
    }

    BRANCH {
        int branch_id PK
        string branch_name
        string location
        int manager_id FK
    }

    ACCOUNT {
        int account_id PK
        string account_number UK
        int customer_id FK
        int branch_id FK
        string account_type
        decimal balance
        date opened_date
    }
```

## Relationships

1. One customer can own multiple accounts.
2. One branch can maintain multiple accounts.
3. One relationship manager can manage multiple branches.
4. Each account belongs to one customer and one branch.

## Key Information

- Primary key: account_id.
- Alternate candidate key: account_number.
- Composite candidate key under the documented assumption: customer_id, account_type, branch_id.
