-- 1. Customers missing email or phone
 SELECT*  FROM customers
WHERE email IS NULL AND phone IS NULL;
-- Here simply we can find the customers who doesn't give an email
-- so, It help us to take action inorder to get solution.


-- 2. Customers missing BOTH email and phone
SELECT *
FROM customers
WHERE email IS NULL AND phone IS NULL;

-- 3. Orders NOT shipped yet
SELECT *
FROM orders
WHERE shipped_date IS NULL;

-- 4. Clean discount using COALESCE
SELECT order_id,
       total_amount,
       discount,
       COALESCE(discount, 0) AS final_discount
FROM orders;

-- 5. Prevent misleading discount ratio using NULLIF
SELECT order_id,
       total_amount,
       discount,
       discount / NULLIF(total_amount, 0) AS discount_rate
FROM orders;
-- If total amount is 0 then our logic will fail. so, we have to prevent this mathimatical error using nullif



-- 6. Total sales per customer
SELECT c.customer_id,
       c.full_name,
       SUM(COALESCE(o.total_amount, 0)) AS total_spent
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

-- 7. Top customer by total spending using window function
SELECT customer_id,
       full_name,
       total_spent,
       RANK() OVER (ORDER BY total_spent DESC) AS rank
FROM (
    SELECT c.customer_id,
           c.full_name,
           SUM(COALESCE(o.total_amount, 0)) AS total_spent
    FROM customers c
    LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.full_name
) t;
--  Here i haave used window functions,join,aggregation,subquery and grouping.