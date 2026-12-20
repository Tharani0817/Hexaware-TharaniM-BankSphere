
-- =====================================================
-- HEXAWARE DAY 05
-- SET 03: HOSPITAL RECORDS
-- TASK 4: INSERT, UPDATE, DELETE AND RETRIEVAL
-- SQL SERVER 2025
-- =====================================================

USE HospitalRecordsDB;
GO

-- =====================================================
-- INSERT DEPARTMENTS
-- =====================================================

INSERT INTO dbo.Department(department_name)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology'),
('General Medicine'),
('ENT'),
('Ophthalmology'),
('Radiology'),
('Dental');
GO

-- =====================================================
-- INSERT PATIENTS
-- =====================================================

INSERT INTO dbo.Patient
(patient_name,address,phone,insurance_id)
VALUES
('Arun Kumar','Coimbatore','9000000001','INS1001'),
('Priya S','Chennai','9000000002','INS1002'),
('Rahul R','Madurai','9000000003','INS1003'),
('Divya M','Trichy','9000000004','INS1004'),
('Kavin P','Salem','9000000005','INS1005'),
('Meena R','Erode','9000000006','INS1006'),
('Vijay K','Kochi','9000000007','INS1007'),
('Anitha S','Bangalore','9000000008','INS1008'),
('Suresh B','Mumbai','9000000009','INS1009'),
('Nisha K','Delhi','9000000010','INS1010');
GO

-- =====================================================
-- INSERT DOCTORS
-- =====================================================

INSERT INTO dbo.Doctor
(doctor_name,department_id)
VALUES
('Dr. Rajesh',1),
('Dr. Priya',2),
('Dr. Kumar',3),
('Dr. Divya',4),
('Dr. Meena',5),
('Dr. Arun',6),
('Dr. Karthik',7),
('Dr. Anitha',8),
('Dr. Suresh',9),
('Dr. Nisha',10);
GO

-- =====================================================
-- INSERT VISITS
-- =====================================================

INSERT INTO dbo.Visit
(patient_id,doctor_id,visit_date,diagnosis,prescription)
VALUES
(1,1,'2026-12-01','Hypertension','Blood pressure medication'),
(2,2,'2026-12-02','Migraine','Pain relief medication'),
(3,3,'2026-12-03','Joint Pain','Physiotherapy'),
(4,4,'2026-12-04','Fever','Paracetamol'),
(5,5,'2026-12-05','Skin Allergy','Skin cream'),
(6,6,'2026-12-06','Cold','Rest and medication'),
(7,7,'2026-12-07','Ear Infection','Ear drops'),
(8,8,'2026-12-08','Eye Infection','Eye drops'),
(9,9,'2026-12-09','Chest Pain','Further examination'),
(10,10,'2026-12-10','Tooth Pain','Dental treatment');
GO

-- =====================================================
-- INSERT BILLING RECORDS
-- =====================================================

INSERT INTO dbo.PatientBilling
(visit_id,bill_amount,billing_date)
VALUES
(1,1500,'2026-12-01'),
(2,1200,'2026-12-02'),
(3,1800,'2026-12-03'),
(4,500,'2026-12-04'),
(5,900,'2026-12-05'),
(6,600,'2026-12-06'),
(7,1000,'2026-12-07'),
(8,800,'2026-12-08'),
(9,2000,'2026-12-09'),
(10,700,'2026-12-10');
GO

-- =====================================================
-- VERIFY INSERTED DATA
-- =====================================================

SELECT * FROM dbo.Department;
SELECT * FROM dbo.Patient;
SELECT * FROM dbo.Doctor;
SELECT * FROM dbo.Visit;
SELECT * FROM dbo.PatientBilling;
GO

-- =====================================================
-- UPDATE PATIENT ADDRESS
-- =====================================================

UPDATE dbo.Patient
SET address = 'Coimbatore North'
WHERE patient_id = 1;
GO

-- =====================================================
-- DELETE A SAMPLE BILLING RECORD
-- =====================================================

-- First display the billing record

SELECT *
FROM dbo.PatientBilling
WHERE billing_id = 10;
GO

DELETE FROM dbo.PatientBilling
WHERE billing_id = 10;
GO

-- Verify deletion

SELECT *
FROM dbo.PatientBilling
WHERE billing_id = 10;
GO

-- =====================================================
-- RETRIEVE PATIENTS VISITED IN DECEMBER 2026
-- =====================================================

SELECT
    p.patient_id,
    p.patient_name,
    v.visit_date,
    v.diagnosis
FROM dbo.Patient p
INNER JOIN dbo.Visit v
ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
AND v.visit_date < '2027-01-01';
GO

-- =====================================================
-- RETRIEVE DOCTORS OF CARDIOLOGY DEPARTMENT
-- USING WHERE AND LIKE
-- =====================================================

SELECT
    d.doctor_id,
    d.doctor_name,
    dep.department_name
FROM dbo.Doctor d
INNER JOIN dbo.Department dep
ON d.department_id = dep.department_id
WHERE dep.department_name LIKE '%Cardiology%';
GO

PRINT 'Hospital Task 4 operations completed.';
GO
