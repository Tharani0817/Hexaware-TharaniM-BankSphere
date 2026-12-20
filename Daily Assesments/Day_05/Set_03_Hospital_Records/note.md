
# Set 03 – Hospital Patient Records and Clinical Notes

## 1. Overview

This case study designs a hospital patient record management database using SQL Server and MongoDB.

## 2. Task 1 – Database Normalisation

### Objective
Normalise the original hospital spreadsheet into Third Normal Form (3NF).

### Original Attributes
- Patient
- Address
- Doctor
- Department
- Visit Date
- Diagnosis
- Prescription
- Bill Amount
- Notes

### Final Tables

1. Patient
2. Doctor
3. Department
4. Visit
5. Billing

### Functional Dependencies

- patient_id → patient_name, address, phone
- doctor_id → doctor_name, department_id
- department_id → department_name
- visit_id → patient_id, doctor_id, visit_date, diagnosis, prescription
- billing_id → visit_id, bill_amount, billing_date

### Decomposition Steps

1. Separate patient information from visit information.
2. Separate doctor information from department information.
3. Keep visit-specific diagnosis and prescription details in Visit.
4. Separate billing details into Billing.
5. Establish primary and foreign key relationships.

### Assumptions

1. Each doctor belongs to one department.
2. Each visit is associated with one patient and one doctor.
3. Each visit has at most one billing record.

## 3. Task 2 – SQL Server Database Creation

Database: HospitalRecordsDB

Tables created:
- Patient
- Doctor
- Department
- Visit
- Billing

Constraints:
- Primary keys
- Foreign keys
- UNIQUE
- CHECK
- DEFAULT
- NOT NULL

### Validation Rules

- Visit dates cannot be earlier than 1900-01-01.
- Bill amounts cannot be negative.
- Default visit status is Open.

## 4. Task 3 – ALTER TABLE Operations

### Operation 1: Add insurance_id

Added insurance_id to Patient.

Effect: Patient records can store insurance identifiers.

### Operation 2: Rename Billing

Renamed Billing to PatientBilling.

Effect: The table is now referenced using the new name.

### Operation 3: Drop Constraint

Removed CK_Visit_Status from Visit.

Effect: The previous status CHECK restriction no longer applies.

## 5. Task 4 – SQL Data Operations

Implemented:
- Department insertion
- Patient insertion
- Doctor insertion
- Visit insertion
- Billing insertion
- Patient address UPDATE
- Billing DELETE
- Patient retrieval by visit month
- Doctor retrieval by department using WHERE and LIKE

## 6. Task 5 – MongoDB Clinical Notes

Collection: clinical_notes

Implemented:
- Collection creation
- JSON Schema validation
- Basic clinical note documents
- Detailed clinical note documents
- insertMany()
- find()

### Different Document Shapes

Shape 1:
Basic patient information, diagnosis and prescription.

Shape 2:
Patient information, diagnosis, clinical observations and test results.

### Why MongoDB?

Clinical notes can contain different observations, test results and prescription details. MongoDB supports flexible document structures while allowing validation of important fields.

## 7. Conclusion

This case study demonstrates hospital database normalisation, SQL Server schema management, DML operations, ALTER TABLE and flexible clinical note storage using MongoDB.
