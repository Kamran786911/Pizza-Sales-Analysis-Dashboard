select * from pizza_sales;

select sum(total_price) as Total_Revenue
from pizza_sales;

select sum(total_price) / count(distinct order_id) as Average_Orders
from pizza_sales;

select SUM(quantity) as total_quantity
from pizza_sales;

select count(distinct order_id) as total_Unique_order
from pizza_sales;

select cast(cast(sum(quantity) as decimal(10,2)) /
cast(count(distinct order_id) as decimal(10,2)) as decimal (10,2)) as avg_order
from pizza_sales;

select DATENAME(dW, order_date) as order_day,
count(distinct order_id) as Total_orders
from pizza_sales
group by datename(DW, order_date);

select DATENAME(MONTH, order_date) as month_name,
count(distinct order_id) as monthly_order
from pizza_sales
group by datename(MONTH, order_date)
order by monthly_order desc;

select pizza_category,sum(total_price) as total_sales,
sum(total_price) *100 /
(select sum(total_price) 
from pizza_sales)
from pizza_sales
where MONTH(order_date) = 1
group by pizza_category;

select pizza_size,cast(sum(total_price) as decimal (10,2)) as total_sales,
cast(sum(total_price) *100 /
(select sum(total_price) from pizza_sales where DATEPART(quarter,order_date)=1) as decimal(10,2)) as PCT
from pizza_sales
where DATEPART(quarter,order_date)=1
group by pizza_size
order by PCT desc;

select top 5 pizza_name, count(distinct order_id) as total_OrderID
from pizza_sales
group by pizza_name
order by total_OrderID desc;

