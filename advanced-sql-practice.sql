-- Task 1: Join query to list all orders with customer names
SELECT 
    orders.id AS order_id,
    customers.first_name,
    customers.last_name,
    orders.order_date,
    orders.total_amount
FROM orders
LEFT JOIN customers ON orders.customer_id = customers.id;

-- Task 2: Total spending per customer
SELECT 
    customers.first_name,
    customers.last_name,
    SUM(orders.total_amount) AS total_spent,
    COUNT(orders.id) AS number_of_orders
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name, customers.last_name;

-- Task 3: Customers who spent more than $300
SELECT 
    customers.first_name,
    customers.last_name,
    SUM(orders.total_amount) AS total_spent
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name, customers.last_name
HAVING SUM(orders.total_amount) > 300;

-- Task 4: Orders for the highest-spending customer
SELECT *
FROM orders
WHERE customer_id = (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    ORDER BY SUM(total_amount) DESC
    LIMIT 1
);
