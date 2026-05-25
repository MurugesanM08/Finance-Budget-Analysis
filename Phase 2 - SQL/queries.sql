-- ============================================================
-- Finance & Budget Analysis Project
-- Phase 2 — SQL Queries (SQLite)
-- Tool: DB Browser for SQLite
-- Table: financials
-- ============================================================

-- NOTE: REPLACE() is used on all currency columns because they
-- were imported as TEXT with $ and , symbols.
-- Columns with spaces are wrapped in double quotes.


-- ------------------------------------------------------------
-- Query 1 — Preview Data
-- Purpose: Verify data imported correctly and check column names
-- ------------------------------------------------------------
SELECT * FROM financials LIMIT 10;


-- ------------------------------------------------------------
-- Query 2 — Total Sales and Profit
-- Purpose: Calculate overall total sales and profit across all records
-- ------------------------------------------------------------
SELECT 
  SUM(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)) AS Total_Sales,
  SUM(CAST(REPLACE(REPLACE(Profit, ',', ''), '$', '') AS REAL)) AS Total_Profit
FROM financials;


-- ------------------------------------------------------------
-- Query 3 — Sales and Profit by Month
-- Purpose: Break down sales and profit per month in chronological order
-- ------------------------------------------------------------
SELECT "Month Name",
  SUM(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)) AS Total_Sales,
  SUM(CAST(REPLACE(REPLACE(Profit, ',', ''), '$', '') AS REAL)) AS Total_Profit
FROM financials
GROUP BY "Month Name"
ORDER BY "Month Number";


-- ------------------------------------------------------------
-- Query 4 — Avg Profit Margin % by Segment
-- Purpose: Compare average profit margin across business segments
-- ------------------------------------------------------------
SELECT Segment,
  ROUND(AVG("Profit Margin %"), 2) AS Avg_Profit_Margin
FROM financials
GROUP BY Segment;


-- ------------------------------------------------------------
-- Query 5 — Total Sales and Profit by Country
-- Purpose: Rank countries by total sales and profit
-- ------------------------------------------------------------
SELECT Country,
  SUM(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)) AS Total_Sales,
  SUM(CAST(REPLACE(REPLACE(Profit, ',', ''), '$', '') AS REAL)) AS Total_Profit
FROM financials
GROUP BY Country
ORDER BY Total_Sales DESC;


-- ------------------------------------------------------------
-- Query 6 — Best Performing Product by Profit
-- Purpose: Find the single most profitable product
-- ------------------------------------------------------------
SELECT Product,
  SUM(CAST(REPLACE(REPLACE(Profit, ',', ''), '$', '') AS REAL)) AS Total_Profit
FROM financials
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 1;


-- ------------------------------------------------------------
-- Query 7 — Months Where Discounts Exceeded Threshold
-- Purpose: Find months where total discounts exceeded $100,000
-- ------------------------------------------------------------
SELECT "Month Name",
  SUM(CAST(REPLACE(REPLACE(Discounts, ',', ''), '$', '') AS REAL)) AS Total_Discounts
FROM financials
GROUP BY "Month Name"
HAVING Total_Discounts > 100000
ORDER BY Total_Discounts DESC;


-- ------------------------------------------------------------
-- Query 8 — Average Sales and Profit by Quarter
-- Purpose: Compare average performance across Q1, Q2, Q3, Q4
-- ------------------------------------------------------------
SELECT Quarter,
  ROUND(AVG(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)), 2) AS Avg_Sales,
  ROUND(AVG(CAST(REPLACE(REPLACE(Profit, ',', ''), '$', '') AS REAL)), 2) AS Avg_Profit
FROM financials
GROUP BY Quarter;


-- ------------------------------------------------------------
-- Query 9 — Sales by Segment and Country
-- Purpose: Drill down into sales by Segment and Country combined
-- ------------------------------------------------------------
SELECT Segment, Country,
  SUM(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)) AS Total_Sales
FROM financials
GROUP BY Segment, Country
ORDER BY Total_Sales DESC;


-- ------------------------------------------------------------
-- Query 10 — Performance Category Summary
-- Purpose: Summarize records by Performance tier
-- ------------------------------------------------------------
SELECT Performance,
  COUNT(*) AS Total_Records,
  SUM(CAST(REPLACE(REPLACE(Sales, ',', ''), '$', '') AS REAL)) AS Total_Sales,
  ROUND(AVG("Profit Margin %"), 2) AS Avg_Margin
FROM financials
GROUP BY Performance
ORDER BY Total_Sales DESC;

-- ============================================================
-- End of queries
-- ============================================================
