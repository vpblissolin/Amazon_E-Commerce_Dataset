
CREATE TABLE orders (
    order_item_id VARCHAR(15),
    order_id VARCHAR(15),
    order_date DATE,
    customer_id VARCHAR(15),
    product_id VARCHAR(15),
    quantity INT,
    unit_list_price_gbp DECIMAL(10, 2),
    discount_pct INT,
    unit_selling_price_gbp DECIMAL(10, 2),
    shipping_mode VARCHAR(30),
    shipping_fee_gbp DECIMAL(10, 2),
    payment_method VARCHAR(50),
    order_status VARCHAR(20),
    total_revenue_gbp DECIMAL(10, 2),
    total_cost_gbp DECIMAL(10, 2),
    net_profit_gbp DECIMAL(10, 2),
    customer_rating DECIMAL(2, 1)
);

