# 📊 Finance & Budget Analysis Project

**Author:** Murugesan M  
**Tools Used:** Microsoft Excel | SQL (SQLite) | Power BI  
**Project Type:** End-to-End Data Analysis Portfolio Project

---

## 📌 Project Overview

This project demonstrates a complete data analysis workflow using real-world financial sales data. The dataset contains 700+ rows of sales records across multiple countries, products and business segments. The project is divided into 3 phases — Excel, SQL and Power BI — each showcasing a different set of data analyst skills.

---

## 🗂️ Project Structure

```
Finance_Budget_Analysis/
│
├── 📊 Phase 1 - Excel/
│   ├── financial_sample_raw.csv
│   ├── financial_sample_clean.xlsx
│   └── Phase1_Documentation.docx
│
├── 🗄️ Phase 2 - SQL/
│   ├── financials.db
│   ├── queries.sql
│   └── Phase2_Documentation.docx
│
├── 📈 Phase 3 - Power BI/
│   ├── Finance_Budget_Analysis.pbix
│   └── Power_BI_Dashboard.png
│
└── 📄 Data_Dictionary.xlsx
```

---

## 📊 Phase 1 — Excel Cleaning & Analysis

**Tool:** Microsoft Excel

### What Was Done:
- Imported raw CSV data with 700+ rows and 19 columns
- Cleaned currency columns containing `$` and `,` symbols
- Fixed data types for numeric, date and text columns
- Added 3 calculated columns:
  - **Profit Margin %** — `=IFERROR(IF(J2=0, 0, L2/J2*100), 0)`
  - **Performance** — categorizes rows as Healthy, Low Margin or Loss
  - **Quarter** — groups months into Q1, Q2, Q3, Q4
- Fixed `#VALUE!` errors using `IFERROR` in both calculated columns
- Built Pivot Tables for Sales by Country, Segment and Month

### Key Insights:
- Identified top revenue-generating countries and segments
- Discovered seasonal sales trends across months and quarters
- Profit Margin % varied significantly across business segments

---

## 🗄️ Phase 2 — SQL Analysis (SQLite)

**Tool:** DB Browser for SQLite

### What Was Done:
- Imported cleaned CSV into SQLite database
- Handled TEXT-formatted currency columns using `REPLACE()` and `CAST()`
- Wrote 10 SQL queries to extract business insights

### SQL Queries Summary:

| # | Query | Purpose |
|---|-------|---------|
| 1 | Preview Data | Verify import and check columns |
| 2 | Total Sales & Profit | Overall business performance |
| 3 | Sales & Profit by Month | Monthly trend analysis |
| 4 | Avg Profit Margin by Segment | Segment profitability comparison |
| 5 | Sales & Profit by Country | Top market identification |
| 6 | Best Product by Profit | Top performing product |
| 7 | High Discount Months | Months with discounts over $100K |
| 8 | Avg Sales & Profit by Quarter | Seasonal performance analysis |
| 9 | Sales by Segment & Country | Combined dimension analysis |
| 10 | Performance Category Summary | Healthy vs Low Margin vs Loss |

### Data Challenges Fixed:
- Currency columns imported as TEXT with `$` and `,` — fixed using `REPLACE()`
- Columns with spaces wrapped in double quotes
- `#VALUE!` errors resolved in Excel before re-import

---

## 📈 Phase 3 — Power BI Dashboard

**Tool:** Power BI Desktop

### What Was Done:
- Connected Power BI to cleaned CSV file
- Cleaned data in Power Query — removed `$` and `,`, fixed data types
- Fixed dash `-` values in Discounts column by replacing with `0`
- Sorted Month Name by Month Number for correct chronological order
- Built 5 interactive visuals:

| Visual | Type | Insight |
|--------|------|---------|
| Total Sales | Card | Overall sales figure |
| Total Profit | Card | Overall profit figure |
| Sales by Country | Bar Chart | Top revenue markets |
| Monthly Sales Trend | Line Chart | Seasonal patterns |
| Sales by Segment | Pie Chart | Segment contribution |

---

## 📄 Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| Segment | Text | Business segment (Government, Midmarket etc.) |
| Country | Text | Country where sale occurred |
| Product | Text | Product name |
| Discount Band | Text | Discount tier applied |
| Units Sold | Number | Number of units sold |
| Manufacturing Price | Currency | Cost to manufacture per unit |
| Sale Price | Currency | Selling price per unit |
| Gross Sales | Currency | Units Sold × Sale Price |
| Discounts | Currency | Total discount amount applied |
| Sales | Currency | Net sales after discounts |
| COGS | Currency | Cost of Goods Sold |
| Profit | Currency | Sales minus COGS |
| Date | Date | Date of transaction |
| Month Number | Number | Month as a number (1-12) |
| Month Name | Text | Month name (January-December) |
| Year | Number | Year of transaction |
| Profit Margin % | Decimal | Profit as a percentage of Sales |
| Performance | Text | Healthy / Low Margin / Loss category |
| Quarter | Text | Q1 / Q2 / Q3 / Q4 |

---

## 💡 Key Takeaways

- Gained hands-on experience cleaning and transforming messy real-world financial data
- Wrote optimized SQL queries handling TEXT-formatted currency values
- Built an interactive Power BI dashboard communicating business insights visually
- Practiced data quality handling including error detection, IFERROR fixes and null handling

---

## 👤 Author

**Murugesan M**  
Aspiring Data Analyst  
Skills: Excel | SQL | Power BI  

---

*This project was built as part of a data analyst portfolio to demonstrate end-to-end data analysis skills.*
