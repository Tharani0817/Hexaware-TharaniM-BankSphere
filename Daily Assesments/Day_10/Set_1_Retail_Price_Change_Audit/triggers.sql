-- Set 1: View for controlled price updates.
CREATE OR ALTER VIEW dbo.product_price
AS
SELECT ProductID, ProductName, CostPrice, SellingPrice
FROM dbo.Products;
GO

-- AFTER UPDATE audit: set-based and safe for multi-row updates.
CREATE OR ALTER TRIGGER dbo.trg_Products_PriceAudit
ON dbo.Products
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.PriceAudit(ProductID,OldPrice,NewPrice,ChangedBy,ChangedAt)
    SELECT i.ProductID,d.SellingPrice,i.SellingPrice,ORIGINAL_LOGIN(),SYSDATETIME()
    FROM inserted AS i
    INNER JOIN deleted AS d ON d.ProductID=i.ProductID
    WHERE i.SellingPrice <> d.SellingPrice;
END;
GO

-- INSTEAD OF trigger on the view: reject below-cost prices and record the attempt.
-- Valid price changes are applied to the base table; its AFTER trigger then audits them.
CREATE OR ALTER TRIGGER dbo.trg_product_price_Validate
ON dbo.product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.RejectedPriceAttempts
        (ProductID,AttemptedPrice,CostPrice,AttemptedBy,AttemptedAt,Reason)
    SELECT i.ProductID,i.SellingPrice,p.CostPrice,ORIGINAL_LOGIN(),SYSDATETIME(),
           'Selling price cannot be below cost price.'
    FROM inserted AS i
    INNER JOIN dbo.Products AS p ON p.ProductID=i.ProductID
    WHERE i.SellingPrice < p.CostPrice;

    -- Apply only valid rows. Invalid rows are logged and deliberately not updated.
    -- Do not THROW after inserting the rejection log: THROW would roll back that log
    -- together with the statement, defeating the requirement to retain the attempt.
    UPDATE p
    SET p.SellingPrice=i.SellingPrice
    FROM dbo.Products AS p
    INNER JOIN inserted AS i ON i.ProductID=p.ProductID
    WHERE i.SellingPrice >= p.CostPrice;
END;
GO
