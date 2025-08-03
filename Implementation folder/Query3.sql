-- Queries - Use case: To identify which vendors supply the most ordered products to build stronger relationships or offer promotions.

-- Query 3

SELECT 
    v.vendor_name,
    COUNT(od.order_detail_id) AS total_orders,
    SUM(od.quantity) AS total_units_sold
FROM Vendors v
JOIN ProductVendor pv 
ON v.vendor_id = pv.vendor_id
JOIN Products p 
ON pv.product_id = p.product_id
JOIN OrderDetails od 
ON p.product_id = od.product_id
GROUP BY 1
ORDER BY 3 DESC;


