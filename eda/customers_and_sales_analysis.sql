/* With the customer and seller tables we want to find the answer to the following questions:
1. What are the top 10 cities with most customers?
2. What are the top 10 states with most customers?
3. Find what top 10 cities come under what states?
4. What are the top 10 cities with most selles?
5. What are the top 10 states with most selles?
6. Find what top 10 cities come under what states?
7. Is there any relation between the geography of customers and sellers?
*/


-- top 10 cities with most customers
select customer_city, count(customer_id) as number_of_customers from olist_customers group by customer_city order by number_of_customers desc limit 10;

-- top 10 states with most customers
select customer_state, count(customer_id) as number_of_customers from olist_customers group by customer_state order by number_of_customers desc limit 10;

-- the top 10 cities come under what states
select customer_city, customer_state, count(customer_id) as number_of_customers from olist_customers group by customer_state, customer_city order by number_of_customers desc limit 10;

-- top 10 cities with most sellers
select seller_city, count(seller_id) as number_of_sellers from olist_seller group by seller_city order by number_of_sellers desc limit 10;

-- top 10 states with most sellers
select seller_state, count(seller_id) as number_of_sellers from olist_seller group by seller_state order by number_of_sellers desc limit 10;

-- top 10 cites with sellers, come under which state
select seller_city, seller_state, count(seller_id) as number_of_sellers from olist_seller group by seller_city, seller_state order by number_of_sellers desc limit 10;

