-- sales and revenue analysis

/* In this sales and revenue analsysis I will try to find out the answer to the following quetions

1. Find the top 10 categories whose avg products price is expensive? Also do find cheapest 10 ?
2. Find the top 10 most ordered product categories?
3. Find out which payment method is most used for orders?
4. Find out the distribution of payment installments ?
5. Find the total orders yearly and monthly?
6. Find out the total sales revenue yearly and monthly?
7. Find out the average frieght paid by customers?
*/


-- query to find top 10 categories whose avg product price is expensive, find the cheapest 10 -- 

WITH avg_mp AS(
SELECT prod.product_category_name, AVG(ord.price) AS average_price FROM public.olist_products AS prod JOIN public.olist_order_items AS ord ON prod.product_id=ord.product_id WHERE product_category_name IS NOT NULL GROUP BY product_category_name ORDER BY AVG(ord.price) DESC LIMIT 10)
SELECT avg_mp.product_category_name, pnt.product_category_name_english, avg_mp.average_price FROM public.olist_product_name_translation AS pnt JOIN avg_mp ON avg_mp.product_category_name=pnt.product_category_name ORDER BY average_price DESC; 

-- we can see that computers and home appliances have the highest average price

WITH avg_mp AS(
SELECT prod.product_category_name, AVG(ord.price) AS average_price FROM public.olist_products AS prod JOIN public.olist_order_items AS ord ON prod.product_id=ord.product_id WHERE product_category_name IS NOT NULL GROUP BY product_category_name ORDER BY AVG(ord.price) LIMIT 10)
SELECT avg_mp.product_category_name, pnt.product_category_name_english, avg_mp.average_price FROM public.olist_product_name_translation AS pnt JOIN avg_mp ON avg_mp.product_category_name=pnt.product_category_name ORDER BY average_price; 


-- we can see that house comfort and flowers have the lowest average price


-- query to get the 10 most ordered product categories -- 

WITH category_count AS
(SELECT product_category_name, COUNT(*) AS items_in_category FROM public.olist_products GROuP BY product_category_name ORDER BY COUNT(*) DESC LIMIT 10)
SELECT pnt.product_category_name_english, category_count.product_category_name, category_count.items_in_category FROM public.olist_product_name_translation AS pnt JOIN category_count ON pnt.product_category_name=category_count.product_category_name ORDER BY items_in_category DESC;
-- we can see that bed-bath-table and sports leisure have the most orders as a category

WITH category_count AS
(SELECT product_category_name, COUNT(*) AS items_in_category FROM public.olist_products GROuP BY product_category_name ORDER BY COUNT(*) ASC LIMIT 10)
SELECT pnt.product_category_name_english, category_count.product_category_name, category_count.items_in_category FROM public.olist_product_name_translation AS pnt JOIN category_count ON pnt.product_category_name=category_count.product_category_name ORDER BY items_in_category ASC;
-- we can see that cd-dvd and security services and computers have the least items ordered as a category



-- query to find which payment method is most used by users --

WITH pay AS 
(SELECT payment_type, COUNT(*) AS payment_count FROM public.olist_order_payments WHERE payment_type!='not_defined' GROUP BY payment_type ORDER BY COUNT(*) DESC),
total_pay AS
(SELECT COUNT(*) AS total_count FROM public.olist_order_payments WHERE payment_type!='not_defined')
SELECT pay.payment_type, pay.payment_count, (pay.payment_count::numeric/total_pay.total_count::numeric)*100 AS percent_pay FROM pay, total_pay;
-- as we can see most people use credit card or boleto

WITH pay AS
(SELECT payment_type, COUNT(*) AS payment_count FROM public.olist_order_payments WHERE payment_type!='not_defined' AND payment_value>200 GROUP BY payment_type ORDER BY COUNT(*) DESC),
total_pay AS
(SELECT COUNT(*) AS total_count FROM public.olist_order_payments WHERE payment_type!='not_defined' AND payment_value>200)
SELECT pay.payment_type, pay.payment_count, (pay.payment_count::numeric/total_pay.total_count::numeric)*100 AS percent_pay FROM pay, total_pay;
-- as we can see when making a big payment (>200) 4 out of 5 people use credit card



-- query to find distribution of payment installments

WITH p AS
(SELECT payment_installments, COUNT(*) AS payment_count FROM public.olist_order_payments GROUP BY payment_installments ORDER BY COUNT(*) DESC),
t AS
(SELECT COUNT(*) AS total_inst FROM public.olist_order_payments)
SELECT p.payment_installments, p.payment_count, (p.payment_count::numeric/t.total_inst::numeric)*100 AS insta_percent FROM p,t;
-- as we can see, half of the payment were done in one time payment
-- and 70% were completed in 3



-- query to get total orders yearly and monthly

SELECT EXTRACT(YEAR FROM order_purchase_timestamp) AS year, COUNT(*) AS purchases_made FROM public.olist_orders GROUP BY year ORDER BY purchases_made DESC;
-- as we can see, every year the number of purchases are increasing, with a sharp rise from 2016-2017


SELECT EXTRACT(YEAR FROM order_purchase_timestamp) AS year, EXTRACT(MONTH FROM order_purchase_timestamp) AS month, COUNT(*) AS purchases_made FROM public.olist_orders GROUP BY year, month ORDER BY purchases_made DESC;

-- as we can see, sales have increased during last months of 2017 and early months of 2018, with very little on sept and oct of 2018



-- query to get total sales revenue, yearly and monthly

SELECT EXTRACT(YEAR FROM ord.order_purchase_timestamp) AS year, COUNT(*) AS items_sold, SUM(itm.price) AS annual_revenue FROM public.olist_orders AS ord JOIN public.olist_order_items itm ON ord.order_id=itm.order_id GROUP BY year ORDER BY SUM(itm.price) DESC;
-- annual revenue

SELECT EXTRACT(YEAR FROM ord.order_purchase_timestamp) AS year, EXTRACT(MONTH FROM ord.order_purchase_timestamp) AS month, COUNT(*) AS items_sold, SUM(itm.price) AS monthly_revenue FROM public.olist_orders AS ord JOIN public.olist_order_items itm ON ord.order_id=itm.order_id GROUP BY year, month ORDER BY SUM(itm.price) DESC;
-- monthly revenue



-- query to get average fright paid by customers ??
SELECT AVG(freight_value) as avg_freight_value FROM public.olist_order_items;
