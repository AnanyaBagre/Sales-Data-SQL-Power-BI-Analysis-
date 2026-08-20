-- ============================================
-- KPI Aggregations (used to power Power BI dashboard cards)
-- ============================================

-- 1. Core KPIs: total revenue, total orders, average order value
SELECT
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales) / COUNT(DISTINCT OrderID), 2) AS AvgOrderValue,
    SUM(Quantity) AS TotalUnitsSold
FROM sales_data;

-- 2. Best and worst performing region
SELECT Region, ROUND(SUM(Sales), 2) AS Revenue
FROM sales_data
GROUP BY Region
ORDER BY Revenue DESC;

-- 3. Top 10 highest-value single orders (for anomaly/VIP order tracking)
SELECT OrderID, OrderDate, Category, Region, Sales
FROM sales_data
ORDER BY Sales DESC
LIMIT 10;

-- 4. Running total of revenue over time (cumulative sales trend)
SELECT
    OrderDate,
    SUM(Sales) OVER (ORDER BY OrderDate) AS CumulativeRevenue
FROM (
    SELECT OrderDate, SUM(Sales) AS Sales
    FROM sales_data
    GROUP BY OrderDate
) daily_sales
ORDER BY OrderDate;
