use company;
#1) Shows the customer locations.


CREATE VIEW view_customer_location as
SELECT CustomerName, Country from Customers;

SELECT * FROM view_customer_location;

#2) Total quantity ordered for each product.

CREATE VIEW total_quantify AS
SELECT P.ProductName,
	SUM(OD.Quantity) AS TotalQuantity
FROM OrderDetails OD
JOIN Products P ON OD.ProductId = P.ProductID
GROUP BY P.ProductName;

SELECT * FROM total_quantify;

#3) Countries With the Most Customers.

CREATE VIEW view_customer_country_count as
SELECT
Country,
COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

SELECT * FROM view_customer_country_count;

#4) Orders with Shipper Information.
CREATE VIEW view_shipper_info AS
SELECT 
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O
JOIN Customers C ON O.CustomerId = C.CustomerId
JOIN Shippers S ON O.ShipperId = S.ShipperId;

SELECT ShipperName, COUNT(*) AS OrderCount
From view_shipper_info
GROUP BY ShipperName
ORDER BY  OrderCount DESC;

SELECT * FROM view_shipper_info;


