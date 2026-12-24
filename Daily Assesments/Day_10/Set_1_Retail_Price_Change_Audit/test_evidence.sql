-- Set 1 tests. Run the invalid test separately because it intentionally throws an error.

-- Test 1: single-row valid update.
UPDATE dbo.product_price SET SellingPrice=775 WHERE ProductID=1;
SELECT * FROM dbo.PriceAudit WHERE ProductID=1 ORDER BY AuditID;

-- Test 2: multi-row valid update; one audit row should be written per changed product.
UPDATE dbo.product_price
SET SellingPrice = CASE ProductID WHEN 2 THEN 375 WHEN 3 THEN 8750 ELSE SellingPrice END
WHERE ProductID IN (2,3);
SELECT * FROM dbo.PriceAudit ORDER BY AuditID;

-- Test 3: invalid below-cost update. Expected: no price change; rejected attempt is logged.
UPDATE dbo.product_price SET SellingPrice=100 WHERE ProductID=1;
SELECT * FROM dbo.Products WHERE ProductID=1;
SELECT * FROM dbo.RejectedPriceAttempts ORDER BY AttemptID;

-- Test 4: mixed valid/invalid batch. Valid rows are applied; invalid rows are logged and skipped.
UPDATE dbo.product_price
SET SellingPrice = CASE ProductID WHEN 1 THEN 800 WHEN 2 THEN 100 ELSE SellingPrice END
WHERE ProductID IN (1,2);
SELECT * FROM dbo.Products WHERE ProductID IN (1,2);
GO
