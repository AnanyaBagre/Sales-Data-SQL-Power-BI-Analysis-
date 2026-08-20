-- ============================================
-- Revenue Trends Analysis
-- Table: sales_data (OrderID, OrderDate, Category, Region, Quantity, UnitPrice, Sales)
-- ============================================

-- 1. Monthly revenue trend
SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS SalesMonth,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    COUNT(DISTINCT OrderID) AS TotalOrders
FROM sales_data
GROUP BY SalesMonth
ORDER BY SalesMonth;

-- 2. Month-over-month revenue growth (%)
SELECT
    SalesMonth,
    TotalRevenue,
    ROUND(
        (TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY SalesMonth))
        / LAG(TotalRevenue) OVER (ORDER BY SalesMonth) * 100, 2
    ) AS MoM_Growth_Percent
FROM (
    SELECT
        DATE_FORMAT(OrderDate, '%Y-%m') AS SalesMonth,
        SUM(Sales) AS TotalRevenue
    FROM sales_data
    GROUP BY SalesMonth
) monthly_sales
ORDER BY SalesMonth;

-- 3. Revenue by region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(AVG(Sales), 2) AS AvgOrderValue
FROM sales_data
GROUP BY Region
ORDER BY TotalRevenue DESC;
