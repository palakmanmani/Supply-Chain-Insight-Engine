create database supply_chain_db;
use supply_chain_db;

-- total revenue by product type

USE supply_chain_db;

SELECT `Product type`,
       ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
       COUNT(*) AS Total_Orders,
       ROUND(AVG(`Price`), 2) AS Avg_Price
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;


-- supplier defect report

SELECT Supplier name,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate,
       ROUND(AVG(`Supplier Rating` (1-10)), 2) AS Avg_Rating,
       COUNT(CASE WHEN `Inspection results` = 'Fail'
             THEN 1 END) AS Failed_Inspections,
       COUNT(*) AS Total_Orders
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Avg_Defect_Rate DESC;

-- revenue by leakage analysis
USE supply_chain_db;

SELECT `Product type`,
       ROUND(SUM(`Revenue generated`), 2) AS Revenue,
       ROUND(SUM(`Shipping costs` +
             `Manufacturing costs` +
             `Costs`), 2) AS Total_Cost,
       ROUND(SUM(`Net Profit`), 2) AS Net_Profit,
       ROUND(AVG(`Profit Margin (%)`), 2) AS Avg_Profit_Margin
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Net_Profit DESC;

-- delivery performance

SELECT `Transportation modes`,
       `Delivery Status`,
       COUNT(*) AS Total_Orders,
       ROUND(AVG(`Shipping costs`), 2) AS Avg_Cost,
       ROUND(AVG(`Shipping times`), 2) AS Avg_Days
FROM supply_chain_data
GROUP BY `Transportation modes`, `Delivery Status`
ORDER BY `Transportation modes`, Total_Orders DESC;

-- profit analysis


SELECT `Product type`,
       ROUND(AVG(`Net Profit`), 2) AS Avg_Net_Profit,
       ROUND(AVG(`Profit Margin (%)`), 2) AS Avg_Profit_Margin,
       COUNT(*) AS Total_Orders
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Avg_Net_Profit DESC;


-- profit analysis
USE supply_chain_db;

SELECT `Product type`,
       ROUND(AVG(`Net Profit`), 2) AS Avg_Net_Profit,
       ROUND(AVG(`Profit Margin (%)`), 2) AS Avg_Profit_Margin,
       COUNT(*) AS Total_Orders
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Avg_Net_Profit DESC;

-- stock status
SELECT `Stock Status`,
       COUNT(*) AS Total_Products,
       ROUND(AVG(`Stock levels`), 2) AS Avg_Stock
FROM supply_chain_data
GROUP BY `Stock Status`
ORDER BY Total_Products DESC;



-- customer analysis
SELECT `Customer demographics`,
       COUNT(*) AS Total_Orders,
       ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Customer demographics`
ORDER BY Total_Revenue DESC;


-- best route
SELECT `Routes`,
       ROUND(AVG(`Shipping costs`), 2) AS Avg_Cost,
       ROUND(AVG(`Shipping times`), 2) AS Avg_Days,
       COUNT(*) AS Total_Orders
FROM supply_chain_data
GROUP BY `Routes`
ORDER BY Avg_Cost ASC