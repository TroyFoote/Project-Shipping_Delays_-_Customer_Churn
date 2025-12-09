/* -- Q9 Which customers are most at risk of churn, based on their average shipping delay?
		Customers are categorized as high risk if their average delay is 5 days or more.
		Medium risk if it's between 3 and 4 days, and low risk if it's less than 3 days.
*/

SELECT 
	o.Customer_ID, 
	c.First_Name, 
	c.Last_Name, 
	ROUND(
		AVG(o.Shipping_Date - o.Order_Date),2) AS avg_shipping_delay, 
	CASE 
		WHEN AVG(o.Shipping_Date - o.Order_Date) >= 5 THEN 'high risk' 
		WHEN AVG(o.Shipping_Date - o.Order_Date) BETWEEN 3 AND 4 THEN 'medium risk' 
		ELSE 'low risk' 
		END AS risk_category 
FROM 
	orders o 
INNER JOIN 
	customers c ON o.Customer_ID = c.ID 
GROUP BY 
	o.Customer_ID, 
	c.First_Name, 
	c.Last_Name 
ORDER BY avg_shipping_delay DESC;