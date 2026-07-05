-- to avoid any errors we first drop existing tables and create new ones

drop table if exists olist_geolocation;
drop table if exists olist_order_payments;
drop table if exists olist_order_reviews;
drop table if exists olist_products;
drop table if exists olist_orders;
drop table if exists olist_sellers;
drop table if exists olist_customers;
drop table if exists olist_product_name_translation;

-- olist geolocation table
create table olist_geolocation
(
    geolocation_zip_code_prefix int,
    geoloacation_lat float,
    geolocation_lng float,
    geolocation_city varchar(100),
    geolocation_state varchar(10)
    
);

-- olist seller table (primary key: seller_id)
create table olist_seller 
(
    seller_id varchar(100) primary key,
    seller_zip_code_prefix int,
    seller_city varchar(100),
    seller_state varchar(10)
);


-- olist customers table (primary key: customer_id)
create table olist_customers(
    customer_id varchar(100) primary key,
    customer_unique_id varchar(100),
    customer_zip_code_prefix int,
    customer_city varchar(100),
    customer_state varchar(10)
);

-- olist orders table (primary key: order_id, foreign key: customer_id)
create table olist_orders  
(
    order_id varchar(100) primary key,
    customer_id varchar(100),
    order_status varchar(100), 
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    foreign key(customer_id) references olist_customers(customer_id)
);
	

-- olist order reviews table (no primary key, foreign key: order_id)
create table olist_order_reviews
(
    review_id VARCHAR(100),
    order_id varchar(100),
    review_score int,
    review_comment_title varchar(255),
    review_comment_message text,
    review_creation_date TIMESTAMP without time zone,
    review_answer_timestamp TIMESTAMP without time zone,
    foreign key (order_id) references olist_orders(order_id)
);


-- olist order payments (no primary key, foreign key: order_id)
create table olist_order_payments
(
    order_id varchar(100),
    payment_sequential int,
    payment_type varchar(100),
    payment_installments int,
    payment_value numeric(10,2),
    foreign key(order_id) references olist_orders(order_id)
);

-- olist product name translation (primary key: product_category_name)
create table olist_product_name_translation(
    product_category_name varchar(100) primary key,
    product_category_name_english varchar(100)
);

-- olist products (primary key: product_id, foreign key: product_category_name)
create table olist_products(
    product_id varchar(100) primary key,
    product_category_name varchar(100),
    product_name_lenght int,
    product_description_lenght int,
    product_photos_qty int,
    product_weight_g int,
    product_length_cm int,
    product_height_cm int,
    product_width_cm int,
    foreign key (product_category_name) references olist_product_name_translation(product_category_name)
);

-- olist order items (no primary key, foreign keys: order_id, product_id, seller_id)
create table olist_order_items(
    order_id VARCHAR(100),
    order_item_id int,
    product_id VARCHAR(100),
    seller_id VARCHAR(100),
    shipping_limit_date TIMESTAMP,
    price numeric(10,2),
    freight_value numeric(10,2),
    foreign key (order_id) references olist_orders(order_id),
    foreign key (product_id) references olist_products(product_id),
    foreign key (seller_id) references olist_seller(seller_id)
);