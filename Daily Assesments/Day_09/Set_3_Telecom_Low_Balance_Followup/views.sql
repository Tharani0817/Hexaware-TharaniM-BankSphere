-- Set 3: Prepaid subscriber and recharge summary views.
CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT SubscriberID,SubscriberName,PhoneNumber,Balance,ValidityEndDate
FROM dbo.Subscribers
WHERE SubscriberType='Prepaid'
WITH CHECK OPTION;
GO

CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT s.SubscriberID,s.SubscriberName,COUNT(r.RechargeID) AS TotalRecharges,
       COALESCE(SUM(r.Amount),0) AS TotalRechargeAmount,
       MAX(r.RechargeDate) AS LastRechargeDate
FROM dbo.Subscribers s
LEFT JOIN dbo.RechargeHistory r ON r.SubscriberID=s.SubscriberID
GROUP BY s.SubscriberID,s.SubscriberName;
GO

-- Row-level hiding: the view returns prepaid rows only, not postpaid subscribers.
SELECT * FROM dbo.vw_prepaid_subscribers;
SELECT * FROM dbo.vw_recharge_summary;
GO
