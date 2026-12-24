-- Set 1: Views
CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT o.OrderID, o.OrderDate, o.OrderStatus, c.CustomerID, c.CustomerName,
       SUM(ol.Quantity * ol.UnitPrice) AS OrderSubtotal
FROM dbo.Orders o
JOIN dbo.Customers c ON c.CustomerID = o.CustomerID
JOIN dbo.OrderLines ol ON ol.OrderID = o.OrderID
GROUP BY o.OrderID, o.OrderDate, o.OrderStatus, c.CustomerID, c.CustomerName;
GO

CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT ProductID, ProductName, StockQty, ReorderLevel
FROM dbo.Products
WHERE StockQty <= ReorderLevel;
GO

-- Updatable single-table view with a filter and CHECK OPTION.
CREATE OR ALTER VIEW dbo.vw_reorder_products
AS
SELECT ProductID, ProductName, CostPrice, SellingPrice, SupplierID, StockQty, ReorderLevel
FROM dbo.Products
WHERE StockQty <= ReorderLevel
WITH CHECK OPTION;
GO

-- Demonstration: valid update stays within the view filter.
UPDATE dbo.vw_reorder_products SET StockQty = ReorderLevel WHERE ProductID = 101;
-- This update is rejected because the resulting row would no longer satisfy StockQty <= ReorderLevel:
-- UPDATE dbo.vw_reorder_products SET StockQty = ReorderLevel + 5 WHERE ProductID = 101;

SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
SELECT * FROM dbo.vw_reorder_products;
GO
