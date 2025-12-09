-- Q6 What % of all orders are delayed more than 3 days?

SELECT 
	ROUND(
		SUM(
			CASE WHEN( shipping_date - order_date) >3 THEN 1 
			ELSE 0 
			END)::decimal / COUNT(*) *100,2) AS Percent_delays_over_3_days 
FROM orders;