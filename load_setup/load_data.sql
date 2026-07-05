-- load data into tables

-- olist_geolocation
copy olist_geolocation from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_geolocation_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_seller
copy olist_seller from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_sellers_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_customers
copy olist_customers from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_customers_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_orders
copy olist_orders from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_orders_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_order_reviews
copy olist_order_reviews from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_order_reviews_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_order_paymnets
copy olist_order_payments from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_order_payments_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_product_name_translation
copy olist_product_name_translation from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_product_category_name_translation.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_products
copy olist_products from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_products_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');

-- olist_order_items
copy olist_order_items from 'D:\programming\data_\brazilian_ecommerce\datasets\olist_order_items_dataset.csv' 
with (format csv, header true, delimiter ',',encoding 'UTF-8');