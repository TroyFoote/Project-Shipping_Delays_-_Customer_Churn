-- Q1 What is the average shipping time / delay overall?

SELECT 
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_shipping_delay
FROM
	orders;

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

-- Q3 Which cities are experiencing the worst shipping delays?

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

-- Q4 Are certain payment methods tied to longer delays?

SELECT 
	payment_method, 
	ROUND(
		AVG((shipping_date - order_date)),2) AS avg_delay 
FROM orders 
GROUP BY payment_method 
ORDER BY avg_delay DESC;
	
/* Q5 Do high value orders take longer to ship? Classify orders as:
	1. high value: total order revenue is greater than or equal to $500.
	2. mid value: total order revenue is between $@00 and $499 (inclusive).
	3. low value: total order revenue is below $200.
*/

WITH order_totals AS (
    SELECT 
        order_id,
        SUM(quantity * price) AS order_total,
        AVG(shipping_date - order_date) AS avg_order_shipping_delay
    FROM orders
    WHERE shipping_date IS NOT NULL AND order_date IS NOT NULL
    GROUP BY order_id
)
SELECT
    CASE
        WHEN order_total >= 500 THEN 'high value'
        WHEN order_total BETWEEN 200 AND 499 THEN 'mid value'
        ELSE 'low value'
    END AS order_value_category,
	COUNT(*) AS total_orders,
    AVG(avg_order_shipping_delay) AS avg_shipping_delay
FROM order_totals
GROUP BY order_value_category
ORDER BY avg_shipping_delay DESC;	

-- Q5 ALTERNATIVE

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


-- Q6 What % of all orders are delayed more than 3 days?

SELECT 
	ROUND(
		SUM(
			CASE WHEN( shipping_date - order_date) >3 THEN 1 
			ELSE 0 
			END)::decimal / COUNT(*) *100,2) AS Percent_delays_over_3_days 
FROM orders;

-- Q7 Join orders with customers for customer level average shipping delay insights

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

-- Q8 Which customers have more than 1 order delayed at least 3 days?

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

/* -- Q9 Which customers are most at risk of churn, based on their average shipping delay?
		Customers are categorised as high risk if their average delay is 5 days or more.
		Medium risk if it's between 3 and 4 days, and low risk if it's less than 3 days.
*/

WITH customer_risk AS ( 
SELECT 
	c.ID AS customer_id, 
	c.First_Name, 
	c.Last_Name, 
	ROUND(
		AVG((o.shipping_date - o.order_date)),2) AS avg_shipping_delay 
FROM customers c 
INNER JOIN orders o ON c.ID = o.Customer_ID 
GROUP BY 
	c.ID, 
	c.First_Name, 
	c.Last_Name 
)	 
SELECT 
	customer_id, 
	First_Name, 
	Last_Name, 
	avg_shipping_delay, 
	CASE 
		WHEN avg_shipping_delay >= 5 THEN 'high risk' 
		WHEN avg_shipping_delay BETWEEN 3 AND 4 THEN 'medium risk' 
		ELSE 'low risk' 
		END AS risk_category 
FROM customer_risk 
ORDER BY avg_shipping_delay DESC;
	
-- Q9 ALTERNATIVE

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

-- other queries

SELECT 
	ROUND(
		SUM(
			CASE WHEN( shipping_date - order_date) <=3 THEN 1 
			ELSE 0 
			END)::decimal / COUNT(*) *100,2) AS Percent_delays_less_3_days 
FROM orders;
