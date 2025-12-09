-- Q2 Which products have the longest average shipping delays?

SELECT 
	product_name,
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_delay
FROM
	orders
GROUP BY
	product_name
ORDER BY
	avg_delay DESC;