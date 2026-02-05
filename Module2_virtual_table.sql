USE LittleLemonDB;

-- Task 1: Create a virtual table OrdersView
CREATE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost AS Cost
FROM Orders
WHERE Quantity > 2;

SELECT * FROM OrdersView;

-- Task 2: Join query for high-value customers
SELECT 
    c.CustomerID,
    c.CustomerName AS FullName,
    o.OrderID,
    o.TotalCost AS Cost,
    m.MenuName,
    mi.CourseName,
    mi.StarterName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Menus m ON o.MenuID = m.MenuID
JOIN MenuItems mi ON m.MenuItemsID = mi.MenuItemsID
WHERE o.TotalCost > 150
ORDER BY o.TotalCost ASC;

-- Task 3: Subquery for menu items with more than 2 orders
SELECT MenuName
FROM Menus
WHERE MenuID = ANY (
    SELECT MenuID
    FROM Orders
    WHERE Quantity > 2
);
