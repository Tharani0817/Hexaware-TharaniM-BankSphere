
# Set 03 – Hospital Records ER Diagram

```mermaid
erDiagram

    PATIENT ||--o{ VISIT : attends

    DEPARTMENT ||--o{ DOCTOR : contains

    DOCTOR ||--o{ VISIT : handles

    VISIT ||--o| BILLING : generates

    PATIENT {
        int patient_id PK
        string patient_name
        string address
        string phone UK
        string insurance_id
    }

    DEPARTMENT {
        int department_id PK
        string department_name UK
    }

    DOCTOR {
        int doctor_id PK
        string doctor_name
        int department_id FK
    }

    VISIT {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        string diagnosis
        string prescription
        string status
    }

    BILLING {
        int billing_id PK
        int visit_id FK
        decimal bill_amount
        date billing_date
    }
```

## Relationships

1. One patient can have multiple visits.
2. One department can contain multiple doctors.
3. One doctor can handle multiple visits.
4. One visit can generate at most one billing record.

## Primary Keys

- patient_id
- department_id
- doctor_id
- visit_id
- billing_id

## Foreign Keys

- Doctor.department_id
- Visit.patient_id
- Visit.doctor_id
- Billing.visit_id
