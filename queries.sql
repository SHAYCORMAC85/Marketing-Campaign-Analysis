-- Campaign conversion rates (fraction)
SELECT 'Campaign 1' AS campaign, COUNT(*) AS customers_contacted, SUM(AcceptedCmp1) AS conversions, AVG(1.0*AcceptedCmp1) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 2' AS campaign, COUNT(*) AS customers_contacted, SUM(AcceptedCmp2) AS conversions, AVG(1.0*AcceptedCmp2) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 3' AS campaign, COUNT(*) AS customers_contacted, SUM(AcceptedCmp3) AS conversions, AVG(1.0*AcceptedCmp3) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 4' AS campaign, COUNT(*) AS customers_contacted, SUM(AcceptedCmp4) AS conversions, AVG(1.0*AcceptedCmp4) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 5' AS campaign, COUNT(*) AS customers_contacted, SUM(AcceptedCmp5) AS conversions, AVG(1.0*AcceptedCmp5) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 6' AS campaign, COUNT(*) AS customers_contacted, SUM(Response) AS conversions, AVG(1.0*Response) AS conversion_rate FROM customers;

-- Segment rates (percent)
SELECT 'Age_Band' AS Category, Age_Band AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Age_Band
UNION ALL
SELECT 'Income_Quartile' AS Category, Income_Quartile AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Income_Quartile
UNION ALL
SELECT 'Education' AS Category, Education AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Education
UNION ALL
SELECT 'Marital_Status' AS Category, Marital_Status AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Marital_Status
UNION ALL
SELECT 'Children_Group' AS Category, Children_Group AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Children_Group
UNION ALL
SELECT 'Tenure_Group' AS Category, Tenure_Group AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Tenure_Group
UNION ALL
SELECT 'Income_Children' AS Category, Income_Children AS Segment, COUNT(*) AS Customers, SUM(Response) AS Conversions, AVG(100.0*Response) AS Conversion_Rate, AVG(Total_Spend) AS Average_Spend FROM customers GROUP BY Income_Children;

-- Campaign 6 actual profit
SELECT COUNT(*) AS customers_contacted, SUM(Response) AS conversions, SUM(Response*Z_Revenue-Z_CostContact) AS profit FROM customers;
