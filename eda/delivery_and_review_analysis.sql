-- delivery and review analysis
/* the purpose of the order analysis is to answer the following questions to gather insights:
1. Find the avergare time it takes for the after the puchase for the payment to be approved?
2. FInd out the fastest and the slowest delivery days or time?
3. Find out the average devlivery time or days ?
4. Find the average difference between the actual delivery and estimated delivery?
5. Find out count of all reviews scores and the avergae review score per delivery?
6. Find the relation between delivery time and review score?
*/


-- 1. average time it take after the purchase for the payment to be aproved
SELECT AVG(order_approved_at-order_purchase_timestamp) AS "Time Taken" FROM public.olist_orders WHERE order_status='delivered';
-- on average, it takes 10 hours for an order to be approved after making the purchase

-- 2. fastest and slowest delivery days or time
SELECT MAX(order_delivered_customer_date-order_purchase_timestamp) AS "Slowest Delivery" FROM public.olist_orders WHERE order_status='delivered';
-- slowest order took 209 days to deliver

SELECT MIN(order_delivered_customer_date-order_purchase_timestamp) AS "Fastest Delivery" FROM public.olist_orders WHERE order_status='delivered';
-- fastest order took 12 hours to be delivered

-- 3. average delivery time
SELECT AVG(order_delivered_customer_date-order_purchase_timestamp) AS "Average Delivery Time" FROM public.olist_orders WHERE order_status='delivered';
-- on average, it take about 12 and a half day for an order to be delivered

SELECT (order_delivered_customer_date-order_purchase_timestamp) AS "Delivery Time" FROM public.olist_orders WHERE (order_delivered_customer_date-order_purchase_timestamp) IS NOT NULL ORDER BY "Delivery Time" DESC LIMIT 100;
-- order was delivered 7 months after being placed

-- 4. average difference between actual delivery and estimate delivery
SELECT AVG(order_estimated_delivery_date-order_delivered_customer_date) AS "Average Delivery Discrepancy" FROM public.olist_orders WHERE order_status='delivered';
-- on average, there is 10 days discrepance between estimated and actual delivery date

-- 5. count of review scores and average review scores per delivery
WITH all_star_ratings AS (
SELECT review_score, COUNT(*) AS "rating_count" FROM public.olist_order_reviews GROUP BY review_score ORDER BY COUNT(*) DESC
),
total_reviews AS (
SELECT COUNT(order_id) AS "total_reviews" FROM public.olist_order_reviews
)
SELECT review_score, rating_count, (rating_count::float/total_reviews::float)*100 AS "percent_rating" FROM all_star_ratings, total_reviews ORDER BY rating_count DESC;
								 -- type casting integers as float to get the rating percent
-- here we can see that 57% of the reviews were 5-star reviews and 11% of the reviews were 1-star 

-- 6. find the relation between delivery_time and review_score

-- review avg if order is delivered before estimated delivery
WITH grouped_early_delivery_ratings AS (
SELECT "Review Score", COUNT(*) AS "number_of_ratings" FROM (SELECT ord.order_id, (ord.order_estimated_delivery_date-ord.order_delivered_customer_date) AS "Discrepancy", rev.review_score AS "Review Score" FROM public.olist_orders AS ord JOIN public.olist_order_reviews AS rev ON ord.order_id=rev.order_id WHERE (ord.order_estimated_delivery_date-ord.order_delivered_customer_date)> INTERVAL '7 days'  AND  ord.order_delivered_customer_date IS NOT NULL ORDER BY "Discrepancy" DESC) GROUP BY "Review Score"),
total_early_delivery_ratings AS (
SELECT COUNT(order_id) AS "total_ratings" FROM public.olist_order_reviews WHERE order_id IN (SELECT order_id FROM public.olist_orders WHERE (order_estimated_delivery_date-order_delivered_customer_date)> INTERVAL '7 days'))
SELECT "Review Score", number_of_ratings, (number_of_ratings::numeric/total_ratings::numeric)*100 AS "percent_ratings" FROM grouped_early_delivery_ratings, total_early_delivery_ratings ORDER BY number_of_ratings DESC;

-- review avg is order is delivered after estimated delivery
WITH grouped_late_delivery_ratings AS (
SELECT "Review Score", COUNT(*) AS "number_of_ratings" FROM (SELECT ord.order_id, (ord.order_delivered_customer_date-ord.order_estimated_delivery_date) AS "Discrepancy", rev.review_score AS "Review Score" FROM public.olist_orders AS ord JOIN public.olist_order_reviews AS rev ON ord.order_id=rev.order_id WHERE (ord.order_delivered_customer_date-ord.order_estimated_delivery_date)> INTERVAL '7 days'  AND  ord.order_delivered_customer_date IS NOT NULL ORDER BY "Discrepancy" DESC) GROUP BY "Review Score"),
total_late_delivery_ratings AS (
SELECT COUNT(order_id) AS "total_ratings" FROM public.olist_order_reviews WHERE order_id IN (SELECT order_id FROM public.olist_orders WHERE (order_delivered_customer_date-order_estimated_delivery_date)> INTERVAL '7 days'))
SELECT "Review Score", number_of_ratings, (number_of_ratings::numeric/total_ratings::numeric)*100 AS "percent_ratings" FROM grouped_late_delivery_ratings, total_late_delivery_ratings ORDER BY number_of_ratings DESC;

-- from the two above queries, we can clearly see that, orders that get delivered late, often get the lowest rating