SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;
  
SELECT *
FROM Customers
WHERE FullName LIKE 'Nguyễn%' 
   OR Address LIKE '%Hà Nội%';
   
   SELECT o.id AS order_id,
       o.order_date,
       o.status,
       c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT 
    c.FullName AS CustomerName, 
    o.OrderDate, 
    p.ProductName, 
    oi.Quantity, 
    oi.UnitPrice
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID;

SELECT c.CustomerID, c.FullName, c.Email, c.PhoneNumber
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;