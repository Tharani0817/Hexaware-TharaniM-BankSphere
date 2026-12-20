
# Entity Relationship Diagram

```mermaid
erDiagram

    SUPPLIER ||--o{ PRODUCT : supplies

    CATEGORY ||--o{ PRODUCT : classifies

    PRODUCT ||--o{ INVENTORY : stocked_in

    WAREHOUSE ||--o{ INVENTORY : stores

    SUPPLIER {
        int supplier_id PK
        string supplier_name
        string supplier_phone
    }

    CATEGORY {
        int category_id PK
        string category_name
    }

    PRODUCT {
        string sku PK
        string product_name
        int category_id FK
        int supplier_id FK
    }

    WAREHOUSE {
        int warehouse_id PK
        string warehouse_name
    }

    INVENTORY {
        string sku PK, FK
        int warehouse_id PK, FK
        int quantity
        int reorder_level
    }
```
