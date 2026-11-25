
--- 고객 주 별 주문수---;
SELECT
    c.customer_state,
    COUNT(o.order_id) AS count_order
FROM olist_customers_dataset AS c
JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY count_order DESC;

---결제 방식 별 주문수---;
SELECT count(DISTINCT p.order_id), p.payment_type 
FROM olist_order_payments_dataset as p
JOIN olist_orders_dataset as o
ON p.order_id = o.order_id
WHERE o.order_status = "delivered"
GROUP BY payment_type;

--- 판매자 주별 매출 ---;
SELECT
    s.seller_state,
    ROUND(SUM(i.price), 2) AS total_price
FROM olist_order_items_dataset AS i
JOIN olist_sellers_dataset AS s
    ON i.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_price DESC;


SELECT * FROM olist_order_reviews_dataset;
SELECT r.review_score, count(o.order_id) as count_order 
FROM olist_order_reviews_dataset as r 
JOIN olist_orders_dataset as o 
ON r.order_id = o.order_id 
GROUP BY r.review_score
ORDER BY count_order DESC;   ---고객 리뷰 점수 별 주문 수---;


SELECT p.product_category_name, ROUND(AVG(r.review_score),2) as avg_review_score 
FROM olist_order_items_dataset as i 
JOIN olist_products_dataset as p  
ON i.product_id = p.product_id 
JOIN olist_order_reviews_dataset as r 
ON i.order_id = r.order_id 
GROUP BY p.product_category_name 
ORDER BY avg_review_score DESC;  ---카테고리별 리뷰점수---;

---카테고리별 매출 탑10 ;
SELECT p.product_category_name, ROUND(SUM(i.price),3) as total_price
FROM olist_order_items_dataset as i 
JOIN olist_products_dataset as p 
ON i.product_id = p.product_id 
GROUP BY p.product_category_name 
ORDER BY total_price DESC
LIMIT 10;

---평균 배송 소요일---; 
SELECT AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)) as avg_delivered_time 
FROM olist_orders_dataset 
WHERE order_status = "delivered"
ORDER BY avg_delivered_time DESC;

---월별 주문 수---;
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') as month, count(order_id) as count_order 
FROM olist_orders_dataset 
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY count_order DESC;

---월별 매출---;
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') as month, ROUND(SUM(i.price),2) as total_price 
FROM olist_order_items_dataset as i 
JOIN  olist_orders_dataset as o 
ON i.order_id = o.order_id 
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m') 
ORDER BY total_price DESC;

---배송 예정일보다 늦게 도착한 주문 비율---;
SELECT ROUND(100.0*COUNT(CASE WHEN DATEDIFF(order_delivered_customer_date,order_estimated_delivery_date) > 0 THEN 1 END)/count(order_id),2)
as late_delivered_per 
FROM olist_orders_dataset
WHERE order_status = "delivered";

---평균 주문 금액---;
SHOW TABLES;
SELECT ROUND(AVG(i.price),2) as avg_price
FROM olist_order_items_dataset as i 
JOIN olist_orders_dataset as o
ON i.order_id = o.order_id 
WHERE o.order_status = "delivered";

SELECT * FROM olist_sellers_dataset;
SELECT * FROM olist_order_items_dataset;
SELECT * FROM olist_customers_dataset;



