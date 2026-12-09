USE northwind;

-- 1. Add a new supplier.
INSERT INTO Suppliers(CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone)
VALUES('Walmart', 'Jerry Johnson', 'CEO', '123 Plain St', 'Chicago', 'IL', '60647', 'USA', '(312) 123-456');

DESCRIBE Products;


-- 2. Add a new product provided by that supplier
INSERT INTO Products(ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES('Cheddar', 30, 4, '10 - 16 oz blocks', 15.0000, 22, 3, 0, 0);

-- 3. List all products and their suppliers.
SELECT ProductID, ProductName, CompanyName
From Products
JOIN Suppliers
    ON products.SupplierID = suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = LAST_INSERT_ID();

-- 5. List the products and prices of all products from that supplier.
SELECT ProductName, UnitPrice, CompanyName
From Products
JOIN Suppliers
    ON products.SupplierID = suppliers.SupplierID
WHERE (suppliers.SupplierID = 30);

-- 6. Delete the new product.
DELETE FROM Products
WHERE ProductID = LAST_INSERT_ID();

-- 7. Delete the new supplier.
DELETE FROM Suppliers
WHERE SupplierID = 30;

-- 8. List all products.
SELECT * FROM Products;

-- 9. List all suppliers.
SELECT * FROM Suppliers;

