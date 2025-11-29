-- Business Intelligence Analysis Queries - Access Compatible Versions
-- Alternative queries for queries that may not work in older Access versions

-- ============================================
-- 6. MONTHLY SALES TREND (ACCESS COMPATIBLE)
-- ============================================
-- Alternative version that works in all Access versions (no LAG function)
SELECT 
    Format(OrderDate, 'yyyy-mm') AS YearMonth,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(TotalAmount) AS Revenue
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY Format(OrderDate, 'yyyy-mm')
ORDER BY YearMonth;

-- To calculate growth, use this query in a report or create a calculated field
-- Or use a subquery approach:

SELECT 
    CurrentMonth.YearMonth,
    CurrentMonth.Revenue,
    PreviousMonth.Revenue AS PreviousMonthRevenue,
    CurrentMonth.Revenue - PreviousMonth.Revenue AS RevenueGrowth
FROM (
    SELECT 
        Format(OrderDate, 'yyyy-mm') AS YearMonth,
        SUM(TotalAmount) AS Revenue
    FROM Orders
    WHERE OrderStatus <> 'Cancelled'
    GROUP BY Format(OrderDate, 'yyyy-mm')
) AS CurrentMonth
LEFT JOIN (
    SELECT 
        Format(OrderDate, 'yyyy-mm') AS YearMonth,
        SUM(TotalAmount) AS Revenue
    FROM Orders
    WHERE OrderStatus <> 'Cancelled'
    GROUP BY Format(OrderDate, 'yyyy-mm')
) AS PreviousMonth ON CurrentMonth.YearMonth = 
    Format(DateAdd('m', 1, CDate(PreviousMonth.YearMonth & '-01')), 'yyyy-mm')
ORDER BY CurrentMonth.YearMonth;

-- ============================================
-- 8. AVERAGE ORDER VALUE BY CUSTOMER SEGMENT (ACCESS COMPATIBLE)
-- ============================================
-- Alternative version using subquery instead of nested aggregation

SELECT 
    CustomerSegment,
    COUNT(*) AS NumberOfCustomers,
    AVG(TotalSpent) AS AverageTotalSpent,
    AVG(AvgOrderValue) AS AverageOrderValue
FROM (
    SELECT 
        c.CustomerID,
        CASE 
            WHEN SUM(o.TotalAmount) >= 50 THEN 'High Value'
            WHEN SUM(o.TotalAmount) >= 25 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS CustomerSegment,
        SUM(o.TotalAmount) AS TotalSpent,
        AVG(o.TotalAmount) AS AvgOrderValue
    FROM Customers c
    INNER JOIN Orders o ON c.CustomerID = o.CustomerID
    WHERE o.OrderStatus <> 'Cancelled'
    GROUP BY c.CustomerID
) AS CustomerSegments
GROUP BY CustomerSegment
ORDER BY 
    CASE CustomerSegment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        ELSE 3
    END;

