
-- =====================================================
-- HEXAWARE DAY 05
-- SET 03: HOSPITAL PATIENT RECORDS
-- TASK 1, TASK 2 AND TASK 3
-- SQL SERVER 2025
-- =====================================================

-- CREATE DATABASE

IF DB_ID('HospitalRecordsDB') IS NULL
BEGIN
    CREATE DATABASE HospitalRecordsDB;
END;
GO

USE HospitalRecordsDB;
GO

-- =====================================================
-- TASK 2: CREATE TABLES
-- =====================================================

-- 1. DEPARTMENT TABLE

IF OBJECT_ID('dbo.Department','U') IS NULL
BEGIN
    CREATE TABLE dbo.Department
    (
        department_id INT IDENTITY(1,1),

        department_name VARCHAR(100) NOT NULL,

        CONSTRAINT PK_Department
            PRIMARY KEY (department_id),

        CONSTRAINT UQ_Department_Name
            UNIQUE (department_name)
    );
END;
GO

-- 2. PATIENT TABLE

IF OBJECT_ID('dbo.Patient','U') IS NULL
BEGIN
    CREATE TABLE dbo.Patient
    (
        patient_id INT IDENTITY(1,1),

        patient_name VARCHAR(100) NOT NULL,

        address VARCHAR(200) NOT NULL,

        phone VARCHAR(15) NOT NULL,

        CONSTRAINT PK_Patient
            PRIMARY KEY (patient_id),

        CONSTRAINT UQ_Patient_Phone
            UNIQUE (phone)
    );
END;
GO

-- 3. DOCTOR TABLE

IF OBJECT_ID('dbo.Doctor','U') IS NULL
BEGIN
    CREATE TABLE dbo.Doctor
    (
        doctor_id INT IDENTITY(1,1),

        doctor_name VARCHAR(100) NOT NULL,

        department_id INT NOT NULL,

        CONSTRAINT PK_Doctor
            PRIMARY KEY (doctor_id),

        CONSTRAINT FK_Doctor_Department
            FOREIGN KEY (department_id)
            REFERENCES dbo.Department(department_id)
            ON UPDATE CASCADE
    );
END;
GO

-- 4. VISIT TABLE

IF OBJECT_ID('dbo.Visit','U') IS NULL
BEGIN
    CREATE TABLE dbo.Visit
    (
        visit_id INT IDENTITY(1,1),

        patient_id INT NOT NULL,

        doctor_id INT NOT NULL,

        visit_date DATE NOT NULL,

        diagnosis VARCHAR(200) NOT NULL,

        prescription VARCHAR(300),

        status VARCHAR(20) NOT NULL
            CONSTRAINT DF_Visit_Status DEFAULT 'Open',

        CONSTRAINT PK_Visit
            PRIMARY KEY (visit_id),

        CONSTRAINT CK_Visit_Date
            CHECK (visit_date >= '19000101'),

        CONSTRAINT CK_Visit_Status
            CHECK (status IN ('Open','Closed','Cancelled')),

        CONSTRAINT FK_Visit_Patient
            FOREIGN KEY (patient_id)
            REFERENCES dbo.Patient(patient_id)
            ON UPDATE CASCADE,

        CONSTRAINT FK_Visit_Doctor
            FOREIGN KEY (doctor_id)
            REFERENCES dbo.Doctor(doctor_id)
            ON UPDATE CASCADE
    );
END;
GO

-- 5. BILLING TABLE

IF OBJECT_ID('dbo.Billing','U') IS NULL
BEGIN
    CREATE TABLE dbo.Billing
    (
        billing_id INT IDENTITY(1,1),

        visit_id INT NOT NULL,

        bill_amount DECIMAL(10,2) NOT NULL,

        billing_date DATE NOT NULL,

        CONSTRAINT PK_Billing
            PRIMARY KEY (billing_id),

        CONSTRAINT UQ_Billing_Visit
            UNIQUE (visit_id),

        CONSTRAINT CK_Billing_Amount
            CHECK (bill_amount >= 0),

        CONSTRAINT FK_Billing_Visit
            FOREIGN KEY (visit_id)
            REFERENCES dbo.Visit(visit_id)
            ON UPDATE CASCADE
    );
END;
GO

-- =====================================================
-- TASK 3: ALTER TABLE OPERATIONS
-- =====================================================

-- OPERATION 1: ADD INSURANCE_ID COLUMN

ALTER TABLE dbo.Patient
ADD insurance_id VARCHAR(30) NULL;
GO

-- VERIFY NEW COLUMN

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Patient';
GO

-- OPERATION 2: RENAME TABLE

EXEC sp_rename
    'dbo.Billing',
    'PatientBilling';
GO

-- VERIFY TABLE RENAME

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO

-- OPERATION 3: DROP A CONSTRAINT

ALTER TABLE dbo.Visit
DROP CONSTRAINT CK_Visit_Status;
GO

-- VERIFY CONSTRAINT REMOVAL

SELECT
    name,
    type_desc
FROM sys.objects
WHERE parent_object_id = OBJECT_ID('dbo.Visit')
AND type_desc = 'CHECK_CONSTRAINT';
GO

PRINT 'Hospital database schema and ALTER operations completed.';
GO
