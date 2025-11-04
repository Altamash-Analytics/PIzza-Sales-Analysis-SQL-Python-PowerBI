UPDATE pizza_sales
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y');

ALTER TABLE pizza_sales
MODIFY COLUMN order_date DATE;

-- If needed, first update the column to proper format:
UPDATE pizza_sales
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y');


# 1.Total Revenue: The sum of the total price of all pizza orders.
select sum(total_price) from pizza_sales;
# 2 Average Order Value: The average amount spent per order, calculated by dividing the total revenue by the total number of orders.
SELECT 
    SUM(total_price) / COUNT(DISTINCT order_id) AS Avg_order_value
FROM pizza_sales;

# 3.Total Pizzas Sold: The sum of the quantities of all pizzas sold.
select sum(quantity) as Total_pizza_sold from pizza_sales;

#4. Total Orders: The total number of orders placed.
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;

#Average Pizzas Per Order: The average number of pizzas sold per order, 
#calculated by dividing the total number of pizzas sold by the total number of orders.

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales;

#Hourly Trend for Total Pizzas Sold:
#Create a chart that displays the hourly trend of total orders
#over a specific time period. This chart will help us identify any patterns 
#or fluctuations in order volumes on a hourly basis.
SELECT 
    HOUR(order_time) AS order_hour,
    SUM(quantity) AS total_pizzas_sold,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY order_hour;

#Weekly Trend for Total Orders:
#Create a Chart that illustrates the weekly trend of total orders throughout the year. 
#This chart will allow us to identify peak weeks or periods of high order activity.
SELECT year(order_date) as Year,
    WEEK(order_date, 1) AS WeekNumber,  -- 1 = week starts on Monday
    COUNT(DISTINCT order_id) AS TotalOrders
FROM pizza_sales
GROUP BY WEEK(order_date, 1)
ORDER BY  WeekNumber;

#3.Percentage of Sales by Pizza Category:
#Create a pie chart that shows the distribution of sales across different pizza categories. 
#This chart will provide insights into the popularity of various pizza categories and their 
#contribution to overall sales.

SELECT 
    pizza_category,
    SUM(total_price) AS total_revenue,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_revenue DESC;

#Percentage of Sales by Pizza Size:
#Generate a pie chart that represents the percentage of sales attributed to different pizza sizes. 
#This chart will help us understand customer preferences for pizza sizes and their impact on sales.

SELECT 
    pizza_size,
    SUM(total_price) AS total_revenue,
    ROUND(SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales) * 100, 2) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_revenue DESC;

#Top 5 Pizzas by Revenue
SELECT 
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;
#Top 5 Pizzas by Quantity Sold
SELECT 
    pizza_name,
    SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

# Top 5 Pizzas by Total Orders
SELECT 
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;
