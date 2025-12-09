SELECT 
	shipping_city,
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_delay
FROM
	orders
GROUP BY
	shipping_city
ORDER BY 
	avg_delay DESC;	