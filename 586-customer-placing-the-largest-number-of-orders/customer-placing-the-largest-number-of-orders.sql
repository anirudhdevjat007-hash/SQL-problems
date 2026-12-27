/* Write your PL/SQL query statement below */

SELECT customer_number
FROM (
    SELECT customer_number,
           RANK() OVER (ORDER BY orders DESC) AS rnk
    FROM (
        SELECT customer_number,
               COUNT(*) AS orders
        FROM Orders
        GROUP BY customer_number
    )
)
WHERE rnk = 1;

