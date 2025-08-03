-- User Defined Functions Implementation

SELECT order_detail_id, order_id, product_id, quantity, unit_price, GetDiscount(quantity) AS ProductDiscount
FROM orderdetails;