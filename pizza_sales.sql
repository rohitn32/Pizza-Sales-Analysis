select * from pizza_sales
--  Total Revenue:
select sum(total_price) as  Total_Revenue  from pizza_sales
-- . Average Order Value
select (sum(total_price)/count(distinct order_id)) as Avg_order_Value 
from pizza_sales
--  Total Pizzas Sold
select sum(quantity)  as Total_Pizzas_Sold from pizza_sales
--  Total Orders
select count(distinct order_id)  as Total_Orders from pizza_sales
--  Average Pizzas Per Order
select CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
from pizza_sales
-- Daily Trend for Total Orders
select DATENAME(dw,order_date) as order_date , COUNT(DISTINCT order_id) as  total_orders 
from pizza_sales
group by  DATENAME(dw,order_date)

-- Hourly Trend for Orders
select datepart(HOUR,order_time) as order_time,COUNT(DISTINCT order_id) as  total_orders 
from pizza_sales
group by datepart(HOUR,order_time)
order by datepart(HOUR,order_time)
--  % of Sales by Pizza Category
select pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category
 -- % of Sales by Pizza Size
 select pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
from pizza_sales
GROUP BY pizza_size
order by pizza_size
 -- Total Pizzas Sold by Pizza Category
 select pizza_category,sum(quantity)as Total_Quantity_Sold
 from pizza_sales
 group by pizza_category
 --  Top 5 Best Sellers by Total Pizzas Sold
select Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC

--  Bottom 5 Best Sellers by Total Pizzas Sold
select Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold asc