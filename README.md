# Warehouse-Retail-Sales-Analysis
End-to-end data cleaning, exploratory SQL analysis (MySQL), and interactive Power BI dashboard analyzing 363,962 warehouse and retail sales records.

Warehouse & Retail Sales Performance Analysis (MySQL + Power BI)


Project Overview

An end-to-end data cleaning, exploratory data analysis (EDA), and business intelligence dashboard project analyzing 363,962 sales and transfer records across beverage categories (Beer, Wine, Liquor, Non-Alcohol, Kegs, and Dunnage). The goal of this project is to uncover channel distribution patterns between direct retail sales and warehouse distribution, identify top-performing suppliers and products, and track multi-year sales trends.

Tech Stack

• Database & Data Cleaning: MySQL / MySQL Workbench
• Business Intelligence & Visualization: Microsoft Power BI Desktop (Power Query, DAX)

1. Data Cleaning & Preparation (MySQL)

Before building visualizations, the raw CSV dataset was imported into MySQL and audited for quality issues:
• Date Standardization: Identified and converted Excel-corrupted serial dates (1905/07/09 through 1905/07/18) back into clean calendar years (2017, 2018, 2019, 2020, 2026), altering the column type from TEXT to INT (sales_year).
• Missing Value Audit: Audited all 8 columns for NULL and blank entries. Found 168 rows missing supplier and 1 row missing item_type. Confirmed these records contained legitimate product sales (e.g., Ice, Store Supplies) rather than junk rows, preserving all volume.
• Data Integrity & Duplicate Checks: Verified zero negative values across retail_sales, retail_transfers, and warehouse_sales, and confirmed recurring item records represented distinct monthly entries within each year rather than import duplicates.

2. Key Business Insights

• Sharp Channel Divide by Product Category:
	• Beer generates the highest total volume (8.40M combined units), with 92.3% distributed via warehouse channels.
	• Liquor leads direct retail sales (971,135 units), with 84.9% sold through retail channels.
	• Wine is the second-largest category overall (2.19M combined units) and maintains a balanced channel mix (37.7% retail / 62.3% warehouse).
• Supplier Concentration: Top volume is led by major beer importers and brewers—Crown Imports (2.18M units), Anheuser-Busch Inc (1.83M), Miller Brewing Company (1.74M), and Heineken USA (1.01M)—followed by E & J Gallo Winery (459K units).
• Channel-Specific Product Leaders:
	• #1 Overall (Combined): Corona Extra Loose NR - 12oz (385,637 combined units; 92.3% warehouse).
	• #1 Retail Product: Tito's Handmade Vodka - 1.75L (33,518 retail units).
	• #1 Wine Product: Sutter Home Chard - 187ml (18,003 combined units).

3. Power BI Dashboard & DAX Measures

Connected Power BI Desktop directly to the cleaned MySQL database (Import mode) to build a single-page interactive executive dashboard featuring KPI cards, channel split stacked bar charts, Top 10 supplier and product rankings, yearly trend lines, and dynamic Category and Year slicers.

Key DAX Measures Used

dax
Combined Sales = SUM('sales warehouse_sales'[retail_sales]) + SUM('sales warehouse_sales'[warehouse_sales])

Retail Share % = DIVIDE(SUM('sales warehouse_sales'[retail_sales]), [Combined Sales], 0)

Warehouse Share % = DIVIDE(SUM('sales warehouse_sales'[warehouse_sales]), [Combined Sales], 0)
Use code with caution.

Repository Contents

• Warehouse_Retail_Sales_Analysis.pbix — Interactive Power BI Desktop report file
• warehouse_sales_cleaning_analysis.sql — MySQL queries used for data cleaning, EDA, and aggregations
• dashboard_preview.png — Screenshot of the completed Power BI dashboard
