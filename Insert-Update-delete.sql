-- 1. Add a new supplier
INSERT INTO Suppliers
(
    CompanyName,
    ContactName,
    ContactTitle,
    Address,
    City,
    Region,
    PostalCode,
    Country,
    Phone
)
VALUES
(
    'Copilot Foods',
    'John Smith',
    'Sales Manager',
    '123 Main Street',
    'Dallas',
    'TX',
    '75001',
    'USA',
    '(555) 555-1234'
);

-- 2. Add a new product provided by that supplier
INSERT INTO Products
(
    ProductName,
    SupplierID,
    CategoryID,
    QuantityPerUnit,
    UnitPrice,
    UnitsInStock,
    UnitsOnOrder,
    ReorderLevel,
    Discontinued
)
VALUES
(
    'Copilot Salsa',
    (SELECT SupplierID
     FROM Suppliers
     WHERE CompanyName = 'Copilot Foods'),
    2,
    '12 jars',
    10.00,
    50,
    0,
    10,
    0
);

-- 3. List all products and their suppliers
SELECT
    p.ProductID,
    p.ProductName,
    s.CompanyName AS Supplier
FROM Products p
JOIN Suppliers s
    ON p.SupplierID = s.SupplierID;

-- 4. Raise the price of your new product by 15%
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'Copilot Salsa';

-- 5. List the products and prices of all products from that supplier
SELECT
    p.ProductName,
    p.UnitPrice
FROM Products p
JOIN Suppliers s
    ON p.SupplierID = s.SupplierID
WHERE s.CompanyName = 'Copilot Foods';

-- 6. Delete the new product
DELETE FROM Products
WHERE ProductName = 'Copilot Salsa';

-- 7. Delete the new supplier
DELETE FROM Suppliers
WHERE CompanyName = 'Copilot Foods';

-- 8. List all products
SELECT *
FROM Products;

-- 9. List all suppliers
SELECT *
FROM Suppliers;
