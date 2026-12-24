-- Set 2: Insurance Premium Processing - sample schema
CREATE TABLE dbo.PolicyCustomers (
    CustomerID INT PRIMARY KEY, CustomerName VARCHAR(100) NOT NULL, Email VARCHAR(150)
);
CREATE TABLE dbo.Policies (
    PolicyID INT PRIMARY KEY, CustomerID INT NOT NULL REFERENCES dbo.PolicyCustomers(CustomerID),
    AgentID INT NOT NULL, PolicyStatus VARCHAR(20) NOT NULL,
    DueDate DATE NOT NULL, BasePremium DECIMAL(10,2) NOT NULL,
    NoClaimYears INT NOT NULL DEFAULT 0, PendingClaim BIT NOT NULL DEFAULT 0
);
CREATE TABLE dbo.PolicyRenewalAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY, PolicyID INT NOT NULL,
    OldDueDate DATE, NewDueDate DATE, OldPremium DECIMAL(10,2),
    NewPremium DECIMAL(10,2), ActionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
CREATE TABLE dbo.PolicyStatusLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY, PolicyID INT NOT NULL,
    OldStatus VARCHAR(20), NewStatus VARCHAR(20), LoggedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
INSERT INTO dbo.PolicyCustomers VALUES (1,'Meena Raj','meena@example.com'),(2,'Arun Kumar','arun@example.com');
INSERT INTO dbo.Policies VALUES
(201,1,501,'Active',DATEADD(DAY,20,CAST(GETDATE() AS DATE)),12000,3,0),
(202,2,502,'Active',DATEADD(DAY,-10,CAST(GETDATE() AS DATE)),9000,0,0),
(203,1,501,'Active',DATEADD(DAY,25,CAST(GETDATE() AS DATE)),15000,5,1);
GO
