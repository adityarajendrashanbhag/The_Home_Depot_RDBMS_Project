-- Queries - Use case: To understand which products have high visibility but low conversion and vice versa.

-- Query 1

SELECT p.product_name,
       COUNT(DISTINCT sv.visit_id) AS visits,
       COUNT(DISTINCT od.order_detail_id) AS orders,
       ROUND(COUNT(DISTINCT od.order_detail_id) * 1.0 / NULLIF(COUNT(DISTINCT sv.visit_id), 0), 2) AS conversion_rate
FROM Products p
LEFT JOIN SiteVisits sv 
ON p.product_id = sv.product_id
LEFT JOIN OrderDetails od 
ON p.product_id = od.product_id
GROUP BY 1
ORDER BY 4 DESC
LIMIT 10;
