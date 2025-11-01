SELECT 
    e.firstName,
    e.lastName,
    e.email,
    o.city,
    o.country
FROM 
    employees AS e
INNER JOIN 
    offices AS o ON e.officeCode = o.officeCode;

SELECT 
    p.productName,
    p.productVendor,
    pl.textDescription
FROM 
    products AS p
LEFT JOIN 
    productlines AS pl ON p.productLine = pl.productLine;

SELECT 
    o.orderNumber,
    o.orderDate,
    o.status,
    c.customerName
FROM 
    customers AS c
RIGHT JOIN 
    orders AS o ON c.customerNumber = o.customerNumber
LIMIT 10;

CREATE TABLE ProductDetail (
    OrderID INT,
    CustomerName VARCHAR(100),
    Products VARCHAR(255)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductPrice DECIMAL(10,2)
);

CREATE TABLE OrdersNF (
    OrderID INT,
    ProductID INT
);
