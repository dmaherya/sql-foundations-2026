-- List all customers located in Toronto
SELECT *
FROM customers
WHERE city = 'Toronto'; 

-- Identify customers who signed up after January 1, 2024
SELECT full_name, signup_date
FROM customers
WHERE signup_date >= '2024-01-01'
ORDER BY signup_date ;

-- Retrieve the 3 most recently signed-up customers
SELECT full_name, signup_date
FROM customers
ORDER BY signup_date DESC
LIMIT 3;

-- Count number of customers per city
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;