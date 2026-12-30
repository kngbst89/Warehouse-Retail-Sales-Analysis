SELECT 
    sales_year,
    SUM(retail_sales) AS total_retail_sales,
    SUM(retail_transfers) AS total_retail_transfers,
    SUM(warehouse_sales) AS total_warehouse_sales
FROM warehouse_sales
GROUP BY sales_year
ORDER BY sales_year;

SELECT 
    item_type,
    SUM(CASE WHEN sales_year = 2017 THEN retail_sales + warehouse_sales ELSE 0 END) AS sales_2017,
    SUM(CASE WHEN sales_year = 2018 THEN retail_sales + warehouse_sales ELSE 0 END) AS sales_2018,
    SUM(CASE WHEN sales_year = 2019 THEN retail_sales + warehouse_sales ELSE 0 END) AS sales_2019,
    SUM(CASE WHEN sales_year = 2020 THEN retail_sales + warehouse_sales ELSE 0 END) AS sales_2020,
    SUM(CASE WHEN sales_year = 2026 THEN retail_sales + warehouse_sales ELSE 0 END) AS sales_2026
FROM warehouse_sales
GROUP BY item_type
ORDER BY sales_2019 DESC;

SELECT 
    SUM(CASE WHEN retail_sales < 0 THEN 1 ELSE 0 END) AS neg_retail_count,
    SUM(CASE WHEN retail_sales < 0 THEN retail_sales ELSE 0 END) AS neg_retail_sum,
    SUM(CASE WHEN retail_transfers < 0 THEN 1 ELSE 0 END) AS neg_transfers_count,
    SUM(CASE WHEN retail_transfers < 0 THEN retail_transfers ELSE 0 END) AS neg_transfers_sum,
    SUM(CASE WHEN warehouse_sales < 0 THEN 1 ELSE 0 END) AS neg_warehouse_count,
    SUM(CASE WHEN warehouse_sales < 0 THEN warehouse_sales ELSE 0 END) AS neg_warehouse_sum
FROM warehouse_sales;

SELECT 
    item_type,
    COUNT(*) AS negative_rows,
    SUM(retail_sales) AS net_retail_sales,
    SUM(warehouse_sales) AS net_warehouse_sales
FROM warehouse_sales
WHERE retail_sales < 0 OR warehouse_sales < 0
GROUP BY item_type;

SELECT 
    sales_year, supplier, item_code, item_description, item_type, 
    retail_sales, retail_transfers, warehouse_sales, 
    COUNT(*) AS duplicate_count
FROM warehouse_sales
GROUP BY 
    sales_year, supplier, item_code, item_description, item_type, 
    retail_sales, retail_transfers, warehouse_sales
HAVING COUNT(*) > 1;

SELECT 
    item_code,
    item_description,
    item_type,
    SUM(retail_sales) AS total_retail,
    SUM(warehouse_sales) AS total_warehouse,
    SUM(retail_sales + warehouse_sales) AS combined_sales
FROM warehouse_sales
GROUP BY item_code, item_description, item_type
ORDER BY combined_sales DESC
LIMIT 10;

SELECT 
    item_code,
    item_description,
    item_type,
    SUM(retail_sales) AS total_retail
FROM warehouse_sales
GROUP BY item_code, item_description, item_type
ORDER BY total_retail DESC
LIMIT 10;

SELECT 
    item_type,
    SUM(retail_sales) AS total_retail,
    SUM(warehouse_sales) AS total_warehouse,
    ROUND(SUM(retail_sales) * 100.0 / NULLIF(SUM(retail_sales + warehouse_sales), 0), 1) AS retail_pct,
    ROUND(SUM(warehouse_sales) * 100.0 / NULLIF(SUM(retail_sales + warehouse_sales), 0), 1) AS warehouse_pct
FROM warehouse_sales
GROUP BY item_type
ORDER BY (SUM(retail_sales) + SUM(warehouse_sales)) DESC;

SELECT 
    supplier,
    SUM(retail_sales) AS total_retail,
    SUM(warehouse_sales) AS total_warehouse,
    SUM(retail_sales + warehouse_sales) AS combined_sales
FROM warehouse_sales
GROUP BY supplier
ORDER BY combined_sales DESC
LIMIT 10;

SELECT 
    item_code,
    item_description,
    SUM(retail_sales) AS total_retail,
    SUM(warehouse_sales) AS total_warehouse,
    SUM(retail_sales + warehouse_sales) AS combined_sales
FROM warehouse_sales
WHERE item_type = 'WINE'
GROUP BY item_code, item_description
ORDER BY combined_sales DESC
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE warehouse_sales
SET sales_year = CASE CAST(sales_year AS CHAR)
    WHEN '1905/07/09' THEN 2017
    WHEN '1905/07/10' THEN 2018
    WHEN '1905/07/11' THEN 2019
    WHEN '1905/07/12' THEN 2020
    WHEN '1905/07/18' THEN 2026
    ELSE sales_year
END;

SELECT DISTINCT sales_year, COUNT(*) 
FROM warehouse_sales 
GROUP BY sales_year;

SELECT DISTINCT sales_year, COUNT(*) 
FROM warehouse_sales 
GROUP BY sales_year;

