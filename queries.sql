   Total Sales
SELECT SUM(sales) AS total_sales FROM sales_data;

   Total Profit
SELECT SUM(profit) AS total_profit FROM sales_data;

   Total Orders
SELECT COUNT(*) AS total_orders FROM sales_data;

   Profit Percentage
SELECT 
    (SUM(profit) / SUM(sales)) * 100 AS profit_percentage 
FROM sales_data;

   Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM sales_data
GROUP BY region;

   Monthly Sales Trend
SELECT 
    MONTH(order_date) AS month,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY MONTH(order_date);

    Category Performance
SELECT 
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY category;

   Top Products
SELECT 
    product,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;