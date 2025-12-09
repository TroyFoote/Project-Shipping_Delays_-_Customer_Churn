-- Q1 What is the average shipping time / delay overall?

SELECT 
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_shipping_delay
FROM
	orders;