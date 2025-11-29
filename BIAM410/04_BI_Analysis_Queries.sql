-- Business Intelligence Analysis Queries for Online Bookstore
-- These queries support sales analysis and business decision-making

-- ============================================
-- 1. TOTAL REVENUE BY MONTH
-- ============================================
-- This query calculates total revenue grouped by year and month
SELECT 
    Year(OrderDate) AS OrderYear,
    Month(OrderDate) AS OrderMonth,
    Format(OrderDate, 'yyyy-mm') AS YearMonth,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    SUM(TotalAmount) AS TotalRevenue,
    AVG(TotalAmount) AS AverageOrderValue
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY Year(OrderDate), Month(OrderDate), Format(OrderDate, 'yyyy-mm')
ORDER BY Year(OrderDate) DESC, Month(OrderDate) DESC;

-- ============================================
-- 2. TOP SELLING BOOKS (BY QUANTITY)
-- ============================================
-- Identifies the best-selling books by total quantity sold
SELECT 
    b.BookID,
    b.Title,
    a.FirstName & ' ' & a.LastName AS AuthorName,
    b.Category,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Subtotal) AS TotalRevenue,
    AVG(od.UnitPrice) AS AveragePrice
FROM OrderDetails od
INNER JOIN Books b ON od.BookID = b.BookID
INNER JOIN Authors a ON b.AuthorID = a.AuthorID
INNER JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY b.BookID, b.Title, a.FirstName, a.LastName, b.Category
ORDER BY TotalQuantitySold DESC;

-- ============================================
-- 3. REVENUE BY CATEGORY
-- ============================================
-- Analyzes sales performance by book category
SELECT 
    b.Category,
    COUNT(DISTINCT od.OrderID) AS NumberOfOrders,
    SUM(od.Quantity) AS TotalBooksSold,
    SUM(od.Subtotal) AS TotalRevenue,
    AVG(od.UnitPrice) AS AverageBookPrice
FROM OrderDetails od
INNER JOIN Books b ON od.BookID = b.BookID
INNER JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY b.Category
ORDER BY TotalRevenue DESC;

-- ============================================
-- 4. TOP CUSTOMERS BY PURCHASE VALUE
-- ============================================
-- Identifies the most valuable customers
SELECT 
    c.CustomerID,
    c.FirstName & ' ' & c.LastName AS CustomerName,
    c.Email,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent,
    AVG(o.TotalAmount) AS AverageOrderValue,
    MAX(o.OrderDate) AS LastOrderDate
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID, c.FirstName, c.LastName, c.Email
ORDER BY TotalSpent DESC;

-- ============================================
-- 5. SALES BY AUTHOR
-- ============================================
-- Analyzes which authors generate the most revenue
SELECT 
    a.AuthorID,
    a.FirstName & ' ' & a.LastName AS AuthorName,
    COUNT(DISTINCT b.BookID) AS NumberOfBooks,
    SUM(od.Quantity) AS TotalBooksSold,
    SUM(od.Subtotal) AS TotalRevenue
FROM Authors a
INNER JOIN Books b ON a.AuthorID = b.AuthorID
INNER JOIN OrderDetails od ON b.BookID = od.BookID
INNER JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY a.AuthorID, a.FirstName, a.LastName
ORDER BY TotalRevenue DESC;

-- ============================================
-- 6. MONTHLY SALES TREND (WITH GROWTH)
-- ============================================
-- Shows month-over-month sales growth
SELECT 
    Format(OrderDate, 'yyyy-mm') AS YearMonth,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(TotalAmount) AS Revenue,
    LAG(SUM(TotalAmount)) OVER (ORDER BY Format(OrderDate, 'yyyy-mm')) AS PreviousMonthRevenue,
    SUM(TotalAmount) - LAG(SUM(TotalAmount)) OVER (ORDER BY Format(OrderDate, 'yyyy-mm')) AS RevenueGrowth
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY Format(OrderDate, 'yyyy-mm')
ORDER BY YearMonth;

-- ============================================
-- 7. INVENTORY ANALYSIS (LOW STOCK ALERT)
-- ============================================
-- Identifies books that need restocking
SELECT 
    b.BookID,
    b.Title,
    b.Category,
    b.StockQuantity,
    SUM(od.Quantity) AS TotalSold,
    CASE 
        WHEN b.StockQuantity < 20 THEN 'Low Stock'
        WHEN b.StockQuantity < 10 THEN 'Critical'
        ELSE 'Adequate'
    END AS StockStatus
FROM Books b
LEFT JOIN OrderDetails od ON b.BookID = od.BookID
LEFT JOIN Orders o ON od.OrderID = o.OrderID AND o.OrderStatus <> 'Cancelled'
GROUP BY b.BookID, b.Title, b.Category, b.StockQuantity
HAVING b.StockQuantity < 20
ORDER BY b.StockQuantity ASC;

-- ============================================
-- 8. AVERAGE ORDER VALUE BY CUSTOMER SEGMENT
-- ============================================
-- Analyzes customer purchasing patterns
SELECT 
    CASE 
        WHEN SUM(o.TotalAmount) >= 50 THEN 'High Value'
        WHEN SUM(o.TotalAmount) >= 25 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerSegment,
    COUNT(DISTINCT c.CustomerID) AS NumberOfCustomers,
    AVG(SUM(o.TotalAmount)) AS AverageTotalSpent,
    AVG(o.TotalAmount) AS AverageOrderValue
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID
ORDER BY AverageTotalSpent DESC;

-- ============================================
-- 9. BOOKS NEVER SOLD
-- ============================================
-- Identifies inventory that hasn't sold
SELECT 
    b.BookID,
    b.Title,
    a.FirstName & ' ' & a.LastName AS AuthorName,
    b.Category,
    b.Price,
    b.StockQuantity
FROM Books b
INNER JOIN Authors a ON b.AuthorID = a.AuthorID
LEFT JOIN OrderDetails od ON b.BookID = od.BookID
WHERE od.BookID IS NULL
ORDER BY b.Title;

-- ============================================
-- 10. DAILY SALES SUMMARY
-- ============================================
-- Provides a daily sales breakdown
SELECT 
    OrderDate,
    COUNT(DISTINCT OrderID) AS OrdersPerDay,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    SUM(TotalAmount) AS DailyRevenue,
    AVG(TotalAmount) AS AverageOrderValue
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY OrderDate
ORDER BY OrderDate DESC;

