/* Do high value orders take longer to ship? Classify orders as:
	1. high value: total order revenue is greater than or equal to $500.
	2. mid value: total order revenue is between $@00 and $499 (inclusive).
	3. low value: total order revenue is below $200.
*/

SELECT
    CASE
        WHEN quantity * price >= 500 THEN 'high value'
        WHEN quantity * price BETWEEN 200 AND 499 THEN 'mid value'
        ELSE 'low value'
    	END AS order_value_category,
	COUNT(*) AS total_orders,
    ROUND(
		AVG(shipping_date - order_date),2) AS avg_shipping_delay
FROM orders
GROUP BY order_value_category
ORDER BY avg_shipping_delay DESC;	