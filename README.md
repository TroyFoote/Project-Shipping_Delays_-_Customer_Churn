# SQL - Shipping Delays and Customer Churn

## Overview
This project investigates shipping performance and customer risk within an e‑commerce dataset. The goal is to uncover operational bottlenecks, highlight patterns in order fulfillment, and identify customers who may be at risk of churn due to poor delivery experiences.



## Business Questions
1. Overall performance – What is the average shipping delay across all orders?
2. Product insights – Which products consistently experience the longest delays?
3. Geographic trends – Which cities are most affected by slow shipping times?
4. Payment method impact – Are certain payment methods linked to longer delays?
5. Order value analysis – Do high‑value orders take longer to ship compared to mid‑value and low‑value orders?
6. Delay threshold – What percentage of orders are delayed more than 3 days?
7. Customer‑level view – What is the average shipping delay per customer?
8. Repeat delays – Which customers have more than one order delayed at least 3 days?
9. Churn risk segmentation – Which customers are most at risk of churn, categorized as:
-High Risk: average delay ≥ 5 days
-Medium Risk: average delay between 3–4 days
-Low Risk: average delay < 3 days


## Analysis Approach
### 1. What is the average shipping delay across all orders?
- Objective: Measure the overall efficiency of order fulfillment by calculating the average delay between order placement and shipping.
- Create a single KPI showing the average shipping delay across the business.

QUERY: [`Q1_avg_shipping_delay.sql`](./Q1_avg_shipping_delay.sql)

#### Visualization:

![Average Shipping Delay](./Images/Q1_Avg_ship_delay.png)

#### Key Findings:
- The average shipping delay across all orders is 2.30 days.

#### Business Insights:
- This benchmark enables consistent evaluation across products, locations, and customer segments.

### 2. Which products have the longest average shipping delay (in days)?
- Objective: Identify products that consistently experience longer shipping delays, highlighting potential supply chain or fulfillment issues.
- This analysis reveals which products are most problematic in terms of shipping delays. Operations teams can use this to investigate whether the delays are due to inventory shortages, supplier issues or fulfillment bottlenecks.

QUERY: [`Q2_avg_products_shipping_delay.sql`](./Q2_avg_products_shipping_delay.sql)

#### Visualization:

![Average Shipping Delay by Product](./Images/Q2_Delay_by_product.png)

#### Key Findings:
- Monitors have the longest average shipping delay of 4 days, followed by Webcams, Keyboards & Laptops. Mice have the shortest delay of 0.5 days.

#### Business Insights:
- The extended delay for monitors may be due to their larger size and more fragile packaging requirements, which can complicate fulfillment and transport.
- Prioritizing fulfillment improvements for these products could reduce overall delay averages.

### 3. Which cities are experiencing the worst shipping delays (in days)?
- Objective: Identify geographic regions where customers face the longest shipping delays, helping the business pinpoint operational bottlenecks tied to location.
- The analysis reveals which cities consistently experience longer shipping times. Operations teams can use this to investigate whether delays are due to distribution center inefficiencies, courier performance, or regional supply chain challenges.

QUERY: [`Q3_avg_city_shipping_delay.sql`](./Q3_avg_city_shipping_delay.sql)

#### Visualization:

![Average Shipping Delay by City](./Images/Q3_Delay_by_city.png)

#### Key Findings:
- San Antonio shows the longest average shipping delay at 7 days, followed by Houston and Chicago. 
- Los Angeles shows the shortest delay at 0.5 days.

#### Business Insights:
- San Antonio and Houston show the worst delays, pointing to regional logistics inefficiencies. Targeted improvements in these areas could yield outsized gains in delivery speed.

### 4. Are certain payment methods tied to longer delays?
- Objective: Determine whether specific payment methods are associated with longer average shipping delays, which could highlight process inefficiencies or risks tied to how customers pay.
- This analysis shows whether operational choke points are linked to specific payment methods. 


QUERY: [`Q4_are_certain_payment_methods_tied_to_longer_delays.sql`](./Q4_are_certain_payment_methods_tied_to_longer_delays.sql)

#### Visualization:

![Average Shipping Delay by Payment Method](./Images/Q4_Delay_by_payment_method.png)

#### Key Findings:
- Payments made via Debit Cards experience longer than average shipping delays.
- Paypal shows the shortest delay at just 0.5 days

#### Business Insights:
- Debit card orders are slower to ship, suggesting backend payment processing may be impacting fulfillment. Streamlining these workflows could improve speed and consistency.

### 5. Do high value orders take longer to ship?
- Objective: Assess whether shipping days are influenced by the monetary value of an order, helping determine if premium customers face slower fulfillment.
- The analysis reveals whether high value customers are receiving slower service. If so, it highlights a critical issue for customer satisfaction and retention, since premium customers expect faster, more reliable shipping.

QUERY: [`Q5_do_high_value_orders_take_longer_to_ship.sql`](./Q5_do_high_value_orders_take_longer_to_ship.sql)

#### Visualization:

<img src="./Images/Q5_Delay_by_value.png" alt="Average Shipping Delay by Order Value" height="350">

#### Key Findings:
- High value orders show the longest delay at 3.67 days.
- Mid value orders show the shortest delay at 1.00 day.

#### Business Insights:
- High-value orders face the longest delays, potentially due to added verification or packaging steps. These delays risk frustrating premium customers and should be addressed urgently.

### 6. What % of all orders are delayed more than 3 days?
- Objective: Quantify the proportion of orders that exceed a 3 day shipping delay threshold, providing a clear KPI for operational performance.
- This analysis highlights the scale of shipping delays across the business. A high percentage signals systemic inefficiencies and helps prioritize process improvements to reduce customer dissatisfaction.

QUERY: [`Q6_orders_are_delayed_more_than_3_days.sql`](./Q6_orders_are_delayed_more_than_3_days.sql)

#### Visualization:

![Delay % over 3 days](./Images/Q6_Delay_%25_over_3_days.png)

#### Key Findings:
- 20% of all orders show a delay of over 3 days.

#### Business Insights:
- 20% of orders exceed the 3-day threshold, defining a clear segment of concern. This metric helps focus operational fixes on the most impactful delay cases.

### 7. Join orders with customers
- Objective: Provide a customer centric view of shipping performance by calculating the average delay per customer. This helps identify which customers are most affected by slow fulfillment.
- This shifts the focus to individual customers. It reveals which customers consistently experience longer delays, enabling customer teams to prioritize outreach and improve retention.

QUERY: [`Q7_join_orders_with_customers.sql`](./Q7_join_orders_with_customers.sql)

#### Visualization:

![Average Shipping Delay by Customer](./Images/Q7_Delay_by_customer.png)

#### Key Findings:
- John has the longest shipping delay of 13 days.
- Jane has a shipping delay of 10 days.
- David has the shortest shipping delay of just 4 days.

#### Business Insights:
- John and Jane face extreme delays, indicating poor service experiences. These cases warrant direct follow-up and may reveal systemic fulfillment issues.

### 8. Which customers have more than 1 order delayed at least 3 days?
- Objective: Identify customers who repeatedly experience significant shipping delays, highlighting those most likely to be dissatisfied.
- This analysis highlights customers who consistently face delays, making them prime candidates for proactive engagement. Addressing their concerns can reduce churn risk and improve overall satisfaction.

QUERY: [`Q8_which_customers_have_more_than_1_order_delayed_at_least_3_days.sql`](./Q8_which_customers_have_more_than_1_order_delayed_at_least_3_days.sql)

#### Visualization:

![Total Orders delayed by Customer](./Images/Q8_Orders_delayed_by_customer.png)

#### Key Findings:
- Both Daniel and Sarah have 50 orders with order delays.

#### Business Insights:
- Daniel and Sarah have the highest number of delayed orders, showing repeat service failures. These customers are at elevated churn risk and should be prioritized for retention efforts.

### 9. Which customers are most at risk of churn?
- Objective: Identify customers who are most likely to stop purchasing due to repeated shipping delays, enabling proactive retention strategies.
- The analysis pinpoints customers who consistently face poor shipping experiences. These customers represent the highest churn risk, making them prime candidates for targeted interventions such as faster shipping, discounts, or personalized outreach.

QUERY: [`Q9_which_customers_are_most_at_risk_of_churn.sql`](./Q9_which_customers_are_most_at_risk_of_churn.sql)

#### Visualization:

![Delay by Risk Category](./Images/Q9_Delay_by_risk_category.png)

#### Key Findings:
- Low risk customers experience the longest shipping delays at 4.

#### Business Insights:
- Risk scoring doesn’t align with delay severity — low-risk customers are facing the worst delays. This suggests the churn model needs refinement to better reflect operational realities.

## Strategic Recommendations

##### Q1: Average Shipping Delay
- Recommendation: Set a target (e.g., <2 days) and track deviations against this baseline. Use it as a KPI for logistics performance reviews.

##### Q2: Product Delays
- Recommendation: Investigate supply chain bottlenecks for bulky/fragile items like monitors. Negotiate with suppliers or carriers for specialized handling, or adjust inventory buffers for these categories.

##### Q3: City Delays
- Recommendation: Audit regional distribution centers and carrier routes in high-delay cities. Consider rebalancing inventory or adding local fulfillment partners to reduce geographic disparities.

##### Q4: Payment Method Delays
- Recommendation: Review backend payment workflows. Automate fraud checks where possible and align fulfillment triggers to payment confirmation speed. Promote faster methods (e.g., PayPal) to customers.

##### Q5: High-Value Orders Delayed Most
- Recommendation: Streamline verification and packaging for premium items. Introduce a “priority lane” for high-value customers to protect satisfaction and loyalty.

##### Q6: 20% of Orders Delayed >3 Days
- Recommendation: Treat this 20% as a “critical risk segment.” Launch an investigation to identify root causes and implement corrective actions. Communicate proactively with affected customers to mitigate dissatisfaction.

##### Q7: Longest Delays by Customer
- Recommendation: Flag extreme delay cases for immediate customer service outreach. Offer goodwill gestures (discounts, expedited shipping) to rebuild trust and prevent churn.

##### Q8: Most Delayed Orders by Customer
- Recommendation: Monitor repeat delay cases closely. Create a retention program targeting these customers with personalized support and improved fulfillment guarantees.

##### Q9: Risk Category Misalignment
- Recommendation: Recalibrate churn risk models to incorporate operational metrics like delay frequency and severity. Ensure risk scoring reflects real service experiences to better prioritize interventions.

## Conclusion
- This analysis provides a comprehensive view of shipping performance across products, cities, payment methods, and customer segments. By establishing a baseline delay of 2.3 days and drilling into specific drivers, we uncovered clear operational bottlenecks and customer‑level risks.
- Key insights highlight that bulky products (e.g., monitors), certain regions (San Antonio, Houston), and slower payment workflows (debit card) contribute disproportionately to delays. High‑value orders, which should represent premium service experiences, are instead facing the longest fulfillment times — a critical risk to customer loyalty.
- From a customer perspective, both individual cases and repeat offenders reveal systemic issues that directly impact satisfaction and retention. Moreover, the misalignment between churn risk scoring and actual delay severity underscores the need to refine predictive models to better reflect operational realities.
Strategically, these findings point to three priorities:
- Operational efficiency: Streamline fulfillment for high‑delay products, regions, and payment methods.
- Customer experience: Proactively address repeat delay cases and protect high‑value customers with priority handling.
- Predictive accuracy: Recalibrate churn risk models to integrate delay metrics, ensuring interventions target the right segments.

## Technical Details
Database: PostgreSQL
Analysis Tools: SQL queries executed in PostgreSQL & PGadmin
Visualization: Generated using external tools - Microsoft Power Bi

#### Dashboard Visualization:

<img src="./Images/Dashboard.png" alt="Shipping Delays & Customer Churn" height="350">
