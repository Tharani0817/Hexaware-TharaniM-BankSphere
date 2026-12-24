-- Set 2: Policies due in the next 30 days; excludes sensitive/internal columns.
CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT p.PolicyID, c.CustomerID, c.CustomerName, c.Email,
       p.PolicyStatus, p.DueDate, p.BasePremium, p.AgentID
FROM dbo.Policies p
JOIN dbo.PolicyCustomers c ON c.CustomerID=p.CustomerID
WHERE p.DueDate >= CAST(GETDATE() AS DATE)
  AND p.DueDate <= DATEADD(DAY,30,CAST(GETDATE() AS DATE));
GO
SELECT * FROM dbo.vw_policy_due;
GO
