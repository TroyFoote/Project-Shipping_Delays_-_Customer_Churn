SELECT 
	ROUND(
		SUM(
			CASE WHEN( shipping_date - order_date) <=3 THEN 1 
			ELSE 0 
			END)::decimal / COUNT(*) *100,2) AS Percent_delays_less_3_days 
FROM orders;