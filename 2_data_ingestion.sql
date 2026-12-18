USE WAREHOUSE OLIST_WH;
USE DATABASE OLIST_DB;
USE SCHEMA RAW;

LIST @OLIST_STAGE;

-- 1. Customers
CREATE OR REPLACE TABLE RAW_CUSTOMERS (
    customer_id VARCHAR,
    customer_unique_id VARCHAR,
    customer_zip_code_prefix VARCHAR,
    customer_city VARCHAR,
    customer_state VARCHAR
);

-- 2. Geolocation
CREATE OR REPLACE TABLE RAW_GEOLOCATION (
    geolocation_zip_code_prefix VARCHAR,
    geolocation_lat VARCHAR,
    geolocation_lng VARCHAR,
    geolocation_city VARCHAR,
    geolocation_state VARCHAR
);

-- 3. Order Items
CREATE OR REPLACE TABLE RAW_ORDER_ITEMS (
    order_id VARCHAR,
    order_item_id VARCHAR,
    product_id VARCHAR,
    seller_id VARCHAR,
    shipping_limit_date VARCHAR,
    price VARCHAR,
    freight_value VARCHAR
);

-- 4. Order Payments
CREATE OR REPLACE TABLE RAW_ORDER_PAYMENTS (
    order_id VARCHAR,
    payment_sequential VARCHAR,
    payment_type VARCHAR,
    payment_installments VARCHAR,
    payment_value VARCHAR
);

-- 5. Order Reviews (Added missing 'TABLE' keyword)
CREATE OR REPLACE TABLE RAW_ORDER_REVIEW (
    review_id VARCHAR,
    order_id VARCHAR,
    review_score VARCHAR,
    review_comment_title VARCHAR,
    review_comment_message VARCHAR,
    review_creation_date VARCHAR,
    review_answer_timestamp VARCHAR
);

-- 6. Orders (Fixed 'CREARE' -> 'CREATE', added 'TABLE', removed '\' before order_delivered_customer_date)
CREATE OR REPLACE TABLE RAW_ORDERS (
    order_id VARCHAR,
    customer_id VARCHAR,
    order_status VARCHAR,
    order_purchase_timestamp VARCHAR,
    order_approved_at VARCHAR,
    order_delivered_carrier_date VARCHAR,
    order_delivered_customer_date VARCHAR,
    order_estimated_delivery_date VARCHAR
);

-- 7. Products (Added missing 'TABLE' keyword)
CREATE OR REPLACE TABLE RAW_PRODUCTS (
    product_id VARCHAR,
    product_category_name VARCHAR,
    product_name_lenght VARCHAR,
    product_description_lenght VARCHAR,
    product_photos_qty VARCHAR,
    product_weight_g VARCHAR,
    product_length_cm VARCHAR,
    product_height_cm VARCHAR,
    product_width_cm VARCHAR
);

-- 8. Sellers (Added missing 'TABLE' keyword)
CREATE OR REPLACE TABLE RAW_SELLERS (
    seller_id VARCHAR,
    seller_zip_code_prefix VARCHAR,
    seller_city VARCHAR,
    seller_state VARCHAR
);

-- 9. Product Category Translation (Added missing 'TABLE' keyword)
CREATE OR REPLACE TABLE RAW_PRODUCT_CATEGORY_TRANSLATION (
    product_category_name VARCHAR,
    product_category_name_english VARCHAR
);

-- ==========================================
-- LOAD ALL 9 CSV FILES FROM @OLIST_STAGE
-- ==========================================

COPY INTO RAW_CUSTOMERS
FROM @OLIST_STAGE/olist_customers_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_GEOLOCATION
FROM @OLIST_STAGE/olist_geolocation_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_ORDER_ITEMS
FROM @OLIST_STAGE/olist_order_items_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_ORDER_PAYMENTS
FROM @OLIST_STAGE/olist_order_payments_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_ORDER_REVIEW
FROM @OLIST_STAGE/olist_order_reviews_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_ORDERS
FROM @OLIST_STAGE/olist_orders_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_PRODUCTS
FROM @OLIST_STAGE/olist_products_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_SELLERS
FROM @OLIST_STAGE/olist_sellers_dataset.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);

COPY INTO RAW_PRODUCT_CATEGORY_TRANSLATION
FROM @OLIST_STAGE/product_category_name_translation.csv
FILE_FORMAT = (FORMAT_NAME = OLIST_CSV_FORMAT);


SELECT 'RAW_CUSTOMERS' AS TBL, COUNT(*) FROM RAW_CUSTOMERS
UNION ALL SELECT 'RAW_GEOLOCATION', COUNT(*) FROM RAW_GEOLOCATION
UNION ALL SELECT 'RAW_ORDER_ITEMS', COUNT(*) FROM RAW_ORDER_ITEMS
UNION ALL SELECT 'RAW_ORDER_PAYMENTS', COUNT(*) FROM RAW_ORDER_PAYMENTS
UNION ALL SELECT 'RAW_ORDER_REVIEW', COUNT(*) FROM RAW_ORDER_REVIEW
UNION ALL SELECT 'RAW_ORDERS', COUNT(*) FROM RAW_ORDERS
UNION ALL SELECT 'RAW_PRODUCTS', COUNT(*) FROM RAW_PRODUCTS
UNION ALL SELECT 'RAW_SELLERS', COUNT(*) FROM RAW_SELLERS
UNION ALL SELECT 'RAW_PRODUCT_CATEGORY_TRANSLATION', COUNT(*) FROM RAW_PRODUCT_CATEGORY_TRANSLATION;