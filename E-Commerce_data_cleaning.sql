CREATE DATABASE ecommerce_project;
USE ecommerce_project;
SELECT COUNT(*) FROM clean_superstore;
SELECT * FROM clean_superstore LIMIT 10;
SELECT ROUND (SUM(SALES), 2) AS Total_Sales
FROM clean_superstore;
SELECT ROUND (SUM(Profit), 2) AS Total_Profit
FROM clean_superstore;
SELECT ROUND ((SUM(PROFIT) / SUM(SALES)) * 100, 2) AS Overall_Profit_Margin_Pct
FROM clean_superstore;
SELECT
 Sub_Category,
 ROUND(SUM(SALES), 2) AS Total_Sales,
 ROUND(SUM(PROFIT), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;
SELECT 
  Country,
  ROUND(SUM(SALES), 2) AS Total_Sales,
  ROUND(SUM(PROFIT), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Country
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT 
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Shipping_Cost), 2) AS Total_Shipping_Cost,
    ROUND((SUM(Shipping_Cost) / SUM(Sales)) * 100, 2) AS Shipping_Pct_Of_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Sub_Category
ORDER BY Total_Shipping_Cost DESC;
SELECT 
    Order_Priority,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Shipping_Cost), 2) AS Total_Shipping_Cost,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Order_Priority
ORDER BY Total_Sales DESC;
SELECT 
    Category,
    ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Category
ORDER BY Avg_Discount_Pct DESC;
SELECT 
    Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM clean_superstore
GROUP BY Year
ORDER BY Year ASC;
SELECT 
    Market,
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Market, Category
ORDER BY Market ASC, Total_Sales DESC;
SELECT 
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM clean_superstore
GROUP BY Category, Sub_Category
ORDER BY Total_Profit ASC;
SELECT 
    ROUND(Discount * 100, 0) AS Discount_Pct,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
GROUP BY Discount_Pct
ORDER BY Discount_Pct ASC;
SELECT 
    CASE 
        WHEN Discount = 0 THEN 'No Discount (0%)'
        WHEN Discount <= 0.20 THEN 'Low Discount (1-20%)'
        ELSE 'High Discount (>20%)'
    END AS Discount_Slab,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM clean_superstore
WHERE Sales > 0
GROUP BY Discount_Slab
ORDER BY Total_Profit DESC;
WITH Product_Ranking AS (
    SELECT 
        Category,
        Sub_Category,
        ROUND(SUM(Profit), 2) AS Total_Profit,
        RANK() OVER(PARTITION BY Category ORDER BY SUM(Profit) DESC) AS Profit_Rank
    FROM clean_superstore
    GROUP BY Category, Sub_Category
)
SELECT * 
FROM Product_Ranking
WHERE Profit_Rank = 1;

