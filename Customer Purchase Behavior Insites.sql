SELECT * FROM Customer

--1. Revenue by gender 
SELECT
	gender,
	SUM(purchase_amount) AS revenue
FROM Customer
GROUP BY gender


--2. High spending discount users
SELECT
	customer_id,
	purchase_amount
FROM Customer
WHERE discount_applied = 'Yes'
AND purchase_amount >= (
						SELECT AVG(purchase_amount)
						FROM Customer
						)


--3. Top 5 products by rating within each item 
SELECT TOP 5
	item_purchased,
	ROUND(AVG(review_rating),2) AS avg_product_rating
FROM Customer
GROUP BY item_purchased
ORDER BY avg_product_rating DESC


--4. Shipping type comparison like does shipping speed correlate with spend?
SELECT
	shipping_type,
	ROUND(AVG(purchase_amount),2) AS average_purchase
FROM Customer
GROUP BY shipping_type
HAVING shipping_type IN ('Standard','Express')


--5. Subscribers VS Non-subscribers
--  Is subscription program actually driving more revenue?	
SELECT 
	subscription_status,
	COUNT(customer_id) AS total_customer,
	AVG(purchase_amount) AS average_spend,
	SUM(purchase_amount) AS total_revenue
FROM Customer
GROUP BY subscription_status


--6. Discount Dependent products
SELECT TOP 5
	item_purchased,
	SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*) AS percentage_purchased
FROM Customer
GROUP BY item_purchased
ORDER BY percentage_purchased DESC


--7.Customer Segmentation ( New , Retuning , Loyal )
(SELECT
	'New' AS customer_type,
	COUNT(*) AS total_customers,
	SUM(previous_purchases) AS number_of_purchases
FROM Customer
WHERE previous_purchases = 1)
UNION
(SELECT
	'Returning',
	COUNT(*),
	SUM(previous_purchases)
FROM Customer
WHERE previous_purchases BETWEEN 2 AND 10)
UNION
(SELECT
	'Loyal',
	COUNT(*),
	SUM(previous_purchases)
FROM Customer
WHERE previous_purchases > 10)


--8. Top 3 products per category 
WITH item_counts AS (
SELECT
	category,
	item_purchased,
	COUNT(customer_id) AS total_orders,
	ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS item_rank

FROM customer
GROUP BY category, item_purchased
)
SELECT item_rank, category, item_purchased, total_orders
FROM item_counts
WHERE item_rank <= 3


--9. Does purchase frequency predict subscription likelihood?
SELECT
	subscription_status,
	COUNT(customer_id) AS repeat_buyers
FROM Customer
WHERE previous_purchases > 5
GROUP BY subscription_status


--10. Revenue by age group
SELECT
	age_group,
	SUM(purchase_amount) AS total_revenue
FROM Customer
GROUP BY age_group
ORDER BY total_revenue DESC
