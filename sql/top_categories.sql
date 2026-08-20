-- ============================================
-- Top Performing Product Categories
-- ============================================

-- 1. Top 5 categories by total revenue
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    SUM(Quantity) AS UnitsSold,
    COUNT(DISTINCT OrderID) AS OrderCount
FROM sales_data
GROUP BY Category
ORDER BY TotalRevenue DESC
LIMIT 5;

-- 2. Category contribution to overall sales (%)
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS CategoryRevenue,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM sales_data), 2) AS PercentOfTotalSales
FROM sales_data
GROUP BY Category
ORDER BY CategoryRevenue DESC;

-- 3. Year-over-year growth by category (used to identify the ~15% sales increase drivers)
SELECT
    Category,
    YEAR(OrderDate) AS SalesYear,
    ROUND(SUM(Sales), 2) AS YearlyRevenue
FROM sales_data
GROUP BY Category, SalesYear
ORDER BY Category, SalesYear;
