-- Set 3: Telecom Low-Balance Follow-up - sample schema
CREATE TABLE dbo.Subscribers (
    SubscriberID INT PRIMARY KEY, SubscriberName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL, SubscriberType VARCHAR(20) NOT NULL,
    Balance DECIMAL(10,2) NOT NULL CHECK (Balance >= 0),
    ValidityEndDate DATE NOT NULL
);
CREATE TABLE dbo.RechargePlans (
    PlanID INT PRIMARY KEY, PlanName VARCHAR(100) NOT NULL,
    RechargeAmount DECIMAL(10,2) NOT NULL CHECK (RechargeAmount > 0),
    ValidityDays INT NOT NULL CHECK (ValidityDays > 0)
);
CREATE TABLE dbo.RechargeHistory (
    RechargeID INT IDENTITY(1,1) PRIMARY KEY, SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
    PlanID INT NOT NULL REFERENCES dbo.RechargePlans(PlanID), Amount DECIMAL(10,2) NOT NULL,
    RechargeDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(), NewBalance DECIMAL(10,2) NOT NULL
);
CREATE TABLE dbo.SubscriberNotifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY, SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
    Message VARCHAR(200) NOT NULL, IsRead BIT NOT NULL DEFAULT 0,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
INSERT INTO dbo.Subscribers VALUES
(301,'Kavin','9000000001','Prepaid',35,DATEADD(DAY,10,CAST(GETDATE() AS DATE))),
(302,'Divya','9000000002','Postpaid',250,DATEADD(DAY,30,CAST(GETDATE() AS DATE))),
(303,'Nila','9000000003','Prepaid',20,DATEADD(DAY,5,CAST(GETDATE() AS DATE)));
INSERT INTO dbo.RechargePlans VALUES (1,'Basic 28 Days',99,28),(2,'Value 56 Days',199,56);
INSERT INTO dbo.RechargeHistory(SubscriberID,PlanID,Amount,NewBalance) VALUES
(301,1,99,134),(301,2,199,333),(303,1,99,119);
GO
