-- Queries - Use case: To detect customers who frequently return items and may require follow-up or support.

-- Query 4

SELECT c.first_name AS cust_fname, c.last_name AS cust_lname,
       COUNT(r.return_id) AS total_returns,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(COUNT(r.return_id) * 1.0 / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS return_rate
FROM Customers c
JOIN Orders o 
ON c.customer_id = o.customer_id
JOIN OrderDetails od 
ON o.order_id = od.order_id
LEFT JOIN Returns r 
ON od.order_detail_id = r.order_detail_id
GROUP BY 1,2
ORDER BY 3 DESC;



