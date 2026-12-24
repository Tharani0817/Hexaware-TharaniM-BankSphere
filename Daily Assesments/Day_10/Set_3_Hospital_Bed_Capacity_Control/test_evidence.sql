-- Set 3 tests. Run the over-capacity insert separately; it intentionally throws.

-- Test 1: one admission into the ICU, which is already full (capacity 1).
-- Expected: meaningful error; no admission row should be inserted.
INSERT INTO dbo.Admissions(AdmissionID,PatientName,WardID,AdmissionStatus)
VALUES (1004,'Patient D',2,'Admitted');

-- Test 2: multi-row insert into General Ward, currently full (capacity 2).
-- Expected: if any row makes occupancy exceed capacity, the entire statement fails.
INSERT INTO dbo.Admissions(AdmissionID,PatientName,WardID,AdmissionStatus)
VALUES (1005,'Patient E',1,'Admitted'),
       (1006,'Patient F',3,'Admitted');

-- Test 3: valid admission to Paediatric Ward (capacity 3; currently empty).
INSERT INTO dbo.Admissions(AdmissionID,PatientName,WardID,AdmissionStatus)
VALUES (1007,'Patient G',3,'Admitted');

-- Test 4: update and delete audit examples.
UPDATE dbo.Admissions SET AdmissionStatus='Discharged' WHERE AdmissionID=1007;
DELETE FROM dbo.Admissions WHERE AdmissionID=1007;

SELECT * FROM dbo.AdmissionAudit ORDER BY AuditID;
SELECT w.WardName,w.BedCapacity,COUNT(a.AdmissionID) AS OccupiedBeds
FROM dbo.Wards w
LEFT JOIN dbo.Admissions a
  ON a.WardID=w.WardID AND a.AdmissionStatus='Admitted'
GROUP BY w.WardName,w.BedCapacity;
GO
