-- 1. List the product id, product name, unit price and category name of all products.
-- Order by category name and within that, by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM Products
JOIN Categories
    ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName, UnitPrice, ProductName;

-- 2. List the product id, product name, unit price and supplier name of all products
-- that cost more than $75. Order by product name.
SELECT ProductID, ProductName, UnitPrice, CompanyName
FROM Products
Join Suppliers
    ON products.SupplierID = suppliers.SupplierID
WHERE (UnitPrice >= 75)
ORDER BY ProductName;

-- 3. List the product id, product name, unit price, category name, and supplier name
-- of every product. Order by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName, CompanyName
FROM Products
JOIN Categories
    ON products.CategoryID = categories.CategoryID
Join Suppliers
    ON products.SupplierID = suppliers.SupplierID
ORDER BY ProductName;

-- 5. List the order id, ship name, ship address, and shipping company name of every
-- order that shipped to Germany.
SELECT OrderID, CompanyName, ShipName, ShipAddress, ShipCountry
From Orders
JOIN Shippers
    ON orders.ShipVia = shippers.ShipperID
WHERE ShipCountry LIKE "%Germany%";

-- 6. List the order id, order date, ship name, ship address of all orders that ordered
-- "Sasquatch Ale"
SELECT orders.OrderID, OrderDate, ShipName, ShipAddress
FROM Orders
JOIN `Order Details`
    ON orders.OrderID = `order details`.OrderID
JOIN Products
    ON `order details`.ProductID = products.ProductID
WHERE (products.ProductID = 34);

