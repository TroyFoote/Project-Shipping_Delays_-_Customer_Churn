SELECT 
	o.Customer_ID, 
	c.First_Name, 
	c.Last_Name, 
	SUM(
		CASE 
			WHEN(o.shipping_date - o.order_date) >3 THEN 1 
			ELSE 0 
			END) AS delayed_orders 
FROM 
	customers c 
INNER JOIN 
	orders o ON c.ID = o.Customer_ID 
GROUP BY 
	o.Customer_ID, 
	c.First_Name, 
	c.Last_Name 
HAVING SUM(
		CASE 
		WHEN(o.shipping_date - o.order_date) >3 THEN 1 
		ELSE 0 
		END) >1		 
ORDER BY delayed_orders DESC;