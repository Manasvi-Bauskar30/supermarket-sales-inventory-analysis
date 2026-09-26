🛒 Supermarket Sales & Inventory Analytics Dashboard (SQL | Pandas | Power BI)
=========================================================================


------------------------------------------------------------------------
📌 Project Overview
-------------------------------------------------------------------------

This project focuses on analyzing supermarket sales data to extract inventory-related insights using proxy-based techniques.
Using SQL, Python (Pandas), and Power BI, the project identifies sales trends, high-demand products, inventory turnover indicators, and business KPIs to support data-driven decision making.

⚠️ Note: The dataset does not contain real-time warehouse stock or supplier logistics data.
Inventory metrics are derived analytically from sales transactions.



----------------------------------------------------------------------
📂 Dataset Information
---------------------------------------------------------------------

Source: Kaggle – Supermarket Sales Dataset

Type: Transaction-level sales data

Records: ~1000 rows

Granularity: Invoice-level sales

Key Columns Used:-
InvoiceID, Branch, City
ProductLine, Quantity, UnitPrice
Sales, COGS, GrossIncome
Date, Month, MonthNumber
Payment, Rating



-----------------------------------------------------------------------
🧱 Database Schema
------------------------------------------------------------------------

CREATE TABLE supermarket_dataset_cleaned (
    InvoiceID TEXT,
    Branch TEXT,
    City TEXT,
    CustomerType TEXT,
    Gender TEXT,
    ProductLine TEXT,
    UnitPrice DOUBLE,
    Quantity INT,
    Tax DOUBLE,
    Sales DOUBLE,
    Date TEXT,
    Time TEXT,
    Payment TEXT,
    COGS DOUBLE,
    GrossMarginPct DOUBLE,
    GrossIncome DOUBLE,
    Rating INT,
    CalculatedSales DOUBLE,
    Month TEXT,
    MonthNumber INT,
    Hour INT,
    HighValueSale TEXT,
    DayName TEXT,
    Weekend INT
);




-------------------------------------------------------------------------
🔧 Tools & Technologies
-------------------------------------------------------------------------

SQL (MySQL) – Data querying & aggregation

Python (Pandas, Matplotlib) – Data cleaning & analysis

Power BI – Interactive dashboards & KPIs

Excel – Initial inspection & preprocessing


🧹 Data Cleaning (Pandas):-
Removed null values
Standardized column names
Converted date & time fields
Created derived columns:
MonthNumber
HighValueSale
Weekend
CalculatedSales


-----------------------------------------------------------------------
📊 Analysis Performed
------------------------------------------------------------------------

🔹 SQL Analysis:-

Sales per product category
High & low demand products
Product ranking by revenue
Inventory turnover (proxy-based using sales volume)
Monthly sales aggregation
Store-wise performance


🔹 Pandas Analysis:-

Seasonal sales trends by product category
Store × product × category grouping
Average inventory days (derived from sales velocity)
High-demand vs low-demand product identification
Stock-out risk estimation (proxy-based)


📌 Inventory metrics are estimated using sales quantity & frequency.

-----------------------------------------------------------------------
📈 Power BI Dashboard Features
-----------------------------------------------------------------------

📌 KPI Cards:-

Total Revenue
Average Rating
High Value Sales Count

📊 Bar Chart:-

Top-selling product lines

📈 Line Chart:-

Monthly sales trends

🧩 Pie Chart:-

Sales contribution by category

🎛 Interactive Filters:-

Branch, City, Product Line, Month


-------------------------------------------------------------------------
📌 Key Insights
-------------------------------------------------------------------------

Certain product lines show strong seasonal demand

Specific branches outperform others consistently

High-demand products contribute majority of revenue

Sales trends can be used to predict inventory pressure


------------------------------------------------------------------------
📁 Project Structure
------------------------------------------------------------------------


Supermarket-Analysis/
│
├── data/
│   └── supermarket_dataset_cleaned.xlsx
|   ___supermarket_dataset_uncleaned.csv
│
├── notebooks/
│   └── pandas_analysis.ipynb
│
├── powerbi/
│   └──supermarket_sales_performance_dashboard.pbix
|    __Dashboard.png
│
├── sql/
│   └── analysis_queries.sql
|   ___schema.sql
│
└── README.md


-------------------------------------------------------------------------
🚀 Future Enhancements
------------------------------------------------------------------------

Add real inventory & supplier datasets

Implement ML-based demand forecasting

Automate stock reorder recommendations



------------------------------------------------------------------------
👤 Author
------------------------------------------------------------------------

Manasvi Bauskar
Computer Science Student | Data Analytics Enthusiast

