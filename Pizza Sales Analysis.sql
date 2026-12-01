create database PizzaSales_Analysis;
use Pizzasales_Analysis;
show tables;
select * from pizzas;
select * from orders;
select * from order_details;
select * from pizza_types;
-- 1. Retrieve the total number of orders placed.
select count(*) as Total_no_of_orders from orders;
-- 2. Calculate the total revenue generated from pizza sales.
 Select round(sum( p.price * o.quantity),2) as Total_Revenue from pizzas p join order_details o on p.pizza_id = o.Pizza_id; 
 -- 3. Identify the highest-priced pizza.
 select pizza_id, max(price) from pizzas group by pizza_id order by max(price) desc limit 1;
 -- 4.Identify the most common pizza size ordered.
 select pizzas.size, count(order_details.quantity) from pizzas join order_details on pizzas.pizza_id = order_details.pizza_id 
 group by pizzas.size order by count(order_details.quantity) desc limit 1;
 -- 5  List the top 5 most ordered pizza types along with their quantities.
SELECT pt.name AS pizza_name,SUM(od.quantity) AS total_quantity FROM order_details od JOIN pizzas p ON od.pizza_id = p.pizza_id 
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name ORDER BY total_quantity DESC LIMIT 5;
 -- 6. Join the necessary tables to find the total quantity of each pizza category ordered.
select pizzas.pizza_id , count(order_details.quantity) from pizzas join order_details on pizzas.pizza_id = order_details.pizza_id 
group by pizzas.pizza_id order by count(order_details.quantity);
-- Q7. Determine the distribution of orders by hour of the day.
SELECT HOUR(time) AS order_hour, COUNT(DISTINCT order_id) AS total_orders FROM orders GROUP BY HOUR(time) ORDER BY order_hour;
-- Q8. Find the category-wise distribution of pizzas.
SELECT category, COUNT(*) AS total_pizza_types FROM pizza_types GROUP BY category ORDER BY total_pizza_types DESC;
-- Q9. Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT o.date, SUM(od.quantity) AS total_pizzas FROM orders o JOIN order_details od ON o.order_id = od.order_id GROUP BY o.date ORDER BY o.date;
-- Q10. Determine the top 3 most ordered pizza types based on revenue.
SELECT pt.name AS pizza_name,ROUND(SUM(od.quantity * p.price), 2) AS total_revenue FROM order_details od JOIN pizzas p ON od.pizza_id = p.pizza_id 
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id GROUP BY pt.name ORDER BY total_revenue DESC LIMIT 3;
-- Q11. Calculate the percentage contribution of each pizza type to total revenue.
SELECT pt.name AS pizza_name,ROUND(SUM(od.quantity * p.price), 2) AS pizza_revenue,
ROUND(SUM(od.quantity * p.price) * 100.0 /(SELECT SUM(od2.quantity * p2.price)FROM order_details od2 JOIN pizzas p2 ON od2.pizza_id = p2.pizza_id),2) 
AS revenue_percentage FROM order_details od JOIN pizzas p ON od.pizza_id = p.pizza_id JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id GROUP BY pt.name ORDER BY revenue_percentage DESC;
-- Q12. Analyze the cumulative revenue generated over time.
SELECT daily_sales.date,daily_sales.daily_revenue,ROUND(SUM(daily_sales.daily_revenue)OVER (ORDER BY daily_sales.date),2) AS cumulative_revenue
FROM (SELECT o.date,SUM(od.quantity * p.price) AS daily_revenue FROM orders o JOIN order_details od ON o.order_id = od.order_id 
JOIN pizzas p ON od.pizza_id = p.pizza_id GROUP BY o.date) AS daily_sales ORDER BY daily_sales.date;
-- Q13. Determine the top 3 most ordered pizza types based on revenue for each pizza category.
WITH pizza_revenue AS (SELECT pt.category, pt.name AS pizza_name, SUM(od.quantity * p.price) AS total_revenue FROM order_details od JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id GROUP BY pt.category, pt.name),
ranked_pizzas AS (SELECT category, pizza_name, total_revenue, RANK() OVER ( PARTITION BY category ORDER BY total_revenue DESC) AS pizza_rank
FROM pizza_revenue) SELECT category, pizza_name, ROUND(total_revenue, 2) AS total_revenue,pizza_rank FROM ranked_pizzas WHERE pizza_rank <= 3 ORDER BY category, pizza_rank;