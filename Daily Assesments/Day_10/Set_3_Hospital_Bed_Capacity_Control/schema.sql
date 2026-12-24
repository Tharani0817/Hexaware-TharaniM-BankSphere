-- Set 3: Hospital Bed Capacity Control
CREATE TABLE dbo.Wards (
    WardID INT PRIMARY KEY,
    WardName VARCHAR(100) NOT NULL,
    BedCapacity INT NOT NULL CHECK (BedCapacity >= 0)
);
CREATE TABLE dbo.Admissions (
    AdmissionID INT PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    WardID INT NOT NULL REFERENCES dbo.Wards(WardID),
    AdmissionStatus VARCHAR(20) NOT NULL CHECK (AdmissionStatus IN ('Admitted','Discharged'))
);
CREATE TABLE dbo.AdmissionAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionID INT NOT NULL,
    ActionType VARCHAR(10) NOT NULL,
    OldWardID INT NULL,
    NewWardID INT NULL,
    OldStatus VARCHAR(20) NULL,
    NewStatus VARCHAR(20) NULL,
    ChangedAt DATETIME2 NOT NULL,
    ChangedBy SYSNAME NOT NULL
);
CREATE TABLE dbo.WardAlerts (
    AlertID INT IDENTITY(1,1) PRIMARY KEY,
    WardID INT NOT NULL,
    Severity VARCHAR(20) NOT NULL,
    AlertMessage VARCHAR(200) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
INSERT INTO dbo.Wards VALUES (1,'General Ward',2),(2,'ICU',1),(3,'Paediatric Ward',3);
INSERT INTO dbo.Admissions VALUES
(1001,'Patient A',1,'Admitted'),
(1002,'Patient B',1,'Admitted'),
(1003,'Patient C',2,'Admitted');
GO
