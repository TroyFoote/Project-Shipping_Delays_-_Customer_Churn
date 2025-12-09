SELECT 
	o.order_id,
	o.order_date,
	o.shipping_date,
	o.product_name,
	c.First_Name, 
	c.Last_Name,
	c.city,
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_shipping_delay 
FROM 
	customers c 
INNER JOIN 
	orders o ON c.ID = o.Customer_ID 
GROUP BY 
	o.order_id,
	o.order_date,
	o.shipping_date,
	o.product_name,
	c.First_Name, 
	c.Last_Name,
	c.city
ORDER BY order_id;