-- INSERT
use company;
-- Q1. Insert a new category called 'Electronics'.

INSERT INTO Categories (CategoryName, Description)
VALUES('Electronics', 'Electronic Devices');

SELECT * FROM  Categories;
-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
INSERT INTO Suppliers(SupplierID, SupplierName, ContactName,Address,City,PostalCode,Country,Phone)
VALUES(31,'Tech Supplies', 'null', 'null', 'null', 'null', 'Germany', 'null');

select * from Suppliers where SupplierID = 31;
-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
INSERT INTO Orders(OrderID, CustomerID, EmployeeID,OrderDate, ShipperID)
VALUES(10445, 
	(SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'),1, CURDATE(),3);
    
SELECT * FROM Orders WHERE OrderID = 10445
-- UPDATE
-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
SET SQL_SAFE_UPDATES = 0;

UPDATE Customers
SET Country = 'Sweden'
WHERE CustomerName = 'Around the Horn';



-- Q5. Increase the price of all products in the Dairy Products category by 100%.
UPDATE Products
SET Price = Price * 222
WHERE CategoryID = (SELECT CategoryID from Categories WHERE CategoryName = "Dairy Products");

SELECT ProductID, ProductName, Price FROM Products WHERE CategoryID = 4;



-- DELETE

-- Q6. Delete the category 'Electronics'.
DELETE FROM Categories
WHERE CategoryName = "Electronics";



-- Q7. Delete orders for CustomerID = 69.
select CustomerID, CustomerName
from Customers Where CustomerID = 69;

Select o.OrderId, o.OrderDate, COUNT(od.OrderDetailID) AS DetailRows
from Orders o 
JOIN OrderDetails od ON od.OrderID = o.OrderID
WHERE o.CustomerID = 69
GROUP BY o.OrderID, o.OrderDate

DELETE od from OrderDetails od
JOIN Orders o on od.OrderID = o.OrderID
WHERE o.CustomerID = '69';

DELETE FROM Orders WHERE CustomerID = 69;
DELETE FROM Customers WHERE CustomerID = 69;


