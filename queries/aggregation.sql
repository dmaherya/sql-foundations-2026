-- Total revenue across all orders
SELECT SUM(total_amount) as total_revenue
FROM orders;

-- Number of orders and revenue per customer
SELECT c.full_name, 
	COUNT(o.order_id) AS order_count,
	SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id =  c.customer_id
GROUP BY c.full_name 
ORDER BY total_spent DESC;

-- Customers with no orders
SELECT
  c.full_name,
  c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;


-- Average order value
SELECT AVG(total_amount) AS avg_order_value
FROM orders;

-- Revenue by month 
SELECT
  DATE_TRUNC('month', order_date) AS month,
  SUM(total_amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month;
