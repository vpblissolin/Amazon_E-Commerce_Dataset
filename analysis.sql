-- 1. Overall business Performance

SELECT COUNT(*) AS total_orders_items,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_revenue_gbp), 2) AS total_cost,
    ROUND(SUM(net_profit_gbp), 2) AS total_net_profit,
    ROUND(
        sum(net_profit_gbp) * 100 / NULLIF(SUM(total_revenue_gbp), 0), 2) AS profit_margin_percentage
FROM orders;


--2. Monthly sales and profitability analysis

SELECT EXTRACT(MONTH FROM order_date) AS sales_month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_revenue_gbp), 2) AS monthly_revenue,
    ROUND(SUM(net_profit_gbp), 2) AS monthly_profit
FROM orders
GROUP BY sales_month
ORDER BY sales_month;


--3. Order status analysis

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(COUNT(DISTINCT order_id) * 100 / (SELECT COUNT (DISTINCT order_id)FROM orders), 2) AS percentage_of_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


--4. Payment method analysis by customer, shipping mode and money movement

SELECT
    payment_method,
    COUNT(customer_id) AS no_of_customers
FROM orders
GROUP BY
    payment_method
ORDER BY
    no_of_customers DESC;


SELECT
    payment_method,
    COUNT(*) FILTER (WHERE shipping_mode IN ('Standard', 'Standard Delivery')) AS standard_delivery,
    COUNT(*) FILTER (WHERE shipping_mode = 'Next-Day Prime')                    AS next_day_prime,
    COUNT(*) FILTER (WHERE shipping_mode = 'Next-Day Express')                  AS next_day_express,
    COUNT(*) FILTER (WHERE shipping_mode = 'Same-Day')                          AS same_day,
    COUNT(*)                                                                    AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

SELECT
    payment_method,
    SUM(total_revenue_gbp) AS total_revenue,
    SUM(total_cost_gbp) AS total_cost,
    SUM(net_profit_gbp) AS total_net_profit
FROM 
    orders
GROUP BY 
    payment_method
ORDER BY 
    total_net_profit DESC;


--5. Discount analysis

SELECT
    discount_pct,
    COUNT(*) AS total_order_items,
    SUM(quantity) AS units_sold,
    ROUND(AVG(unit_selling_price_gbp), 2) AS avg_selling_price,
    ROUND(SUM(total_revenue_gbp), 2) AS total_revenue,
    ROUND(SUM(net_profit_gbp), 2) AS total_profit
FROM orders
GROUP BY discount_pct
ORDER BY discount_pct;



--6. Customer satisfaction analysis

SELECT
    ROUND(AVG(customer_rating), 2) AS average_rating,
    COUNT(customer_rating) AS rated_order_items,
    COUNT(*) FILTER (WHERE customer_rating >= 4) AS positive_ratings,
    COUNT(*) FILTER (WHERE customer_rating =3) AS medium_rating,
    COUNT(*) FILTER (WHERE customer_rating <= 2) AS low_ratings
FROM orders;


--7. Customer performance analysis

SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_purchased,
    ROUND(SUM(total_revenue_gbp), 2) AS total_revenue,
    ROUND(SUM(net_profit_gbp), 2) AS total_profit
FROM orders
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 20;