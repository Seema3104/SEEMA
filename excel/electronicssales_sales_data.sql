create database electronicssales;

use electronicssales;

select * from electronicssales_sales_data;

# 1. Total sales
select sum(amount) as total_sales from electronicssales_sales_data;

# 2. Total Quantity Sold
select sum(units_sold) as total_units from electronicssales_sales_data;

# 3. Total number of products
select count(distinct product) as Total_Products from electronicssales_sales_data;

# 4. City-wise sales
Select city,
sum(amount) as total_sales from electronicssales_sales_data
group by city
Order by total_sales desc;

# Category-wise sales
Select category,
sum(amount) as Total_sales from electronicssales_sales_data
group by category
Order by total_sales desc;

select * from electronicssales_sales_data;
# 6. Sales representative performance....
select Sales_Rep,
sum(amount) as total_sales,
sum(Units_Sold) as total_Units from electronicssales_sales_data
group by Sales_Rep
order by total_sales desc;

# 7. Monthly sales......

SELECT
    DATE_FORMAT(date, '%m') AS Month_No,
    DATE_FORMAT(date, '%M') AS Month_Name,
    SUM(amount) AS Total_Sales
FROM electronicssales_sales_data
WHERE date IS NOT NULL
GROUP BY DATE_FORMAT(date, '%m'),
         DATE_FORMAT(date, '%M')
ORDER BY Month_No;

select * from electronicssales_sales_data;





