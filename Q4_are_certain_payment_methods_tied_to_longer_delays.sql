-- Q4 Are certain payment methods tied to longer delays?

SELECT 
	payment_method, 
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_delay 
FROM orders 
GROUP BY payment_method 
ORDER BY avg_delay DESC;