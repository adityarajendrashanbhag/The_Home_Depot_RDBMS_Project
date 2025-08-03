-- Queries - Use case: To detect which product categories have higher return rates to improve quality or descriptions of the category.

-- Query 2

SELECT 
    c.category_name,
    COUNT(r.return_id) AS total_returns,
    COUNT(od.order_detail_id) AS total_orders,
    ROUND(COUNT(r.return_id)*1.0 / NULLIF(COUNT(od.order_detail_id), 0), 2) AS return_rate
FROM Categories c
JOIN Products p 
ON c.category_id = p.category_id
JOIN OrderDetails od 
ON p.product_id = od.product_id
LEFT JOIN Returns r 
ON od.order_detail_id = r.order_detail_id
GROUP BY 1
ORDER BY 4 DESC;

