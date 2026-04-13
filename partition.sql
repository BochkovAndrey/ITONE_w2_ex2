drop table if exists orders;
CREATE TABLE if not exists orders (
    order_id        SERIAL,
    customer_id     BIGINT NOT NULL,
    product_id      BIGINT NOT NULL,
    order_date      DATE NOT NULL,
    amount          NUMERIC(18,2),
    status          VARCHAR(20),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) PARTITION BY RANGE (order_date);


CREATE INDEX if not exists idx_orders_order_date ON orders (order_date);
CREATE INDEX if not exists idx_orders_customer_id ON orders (customer_id);
CREATE INDEX if not exists idx_orders_product_id ON orders (product_id);
CREATE INDEX if not exists idx_orders_status ON orders (status);


CREATE TABLE orders_2023 PARTITION OF orders
    FOR VALUES FROM ('2023-01-01') TO ('2024-01-01');
CREATE TABLE orders_2024 PARTITION OF orders
    FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');
CREATE TABLE orders_2025 PARTITION OF orders
    FOR VALUES FROM ('2025-01-01') TO ('2026-01-01');
CREATE TABLE orders_2026 PARTITION OF orders
    FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');


INSERT INTO orders (customer_id, product_id, order_date, amount, status) VALUES
    (1, 11, '2023-03-15', 15.50, 'completed'),
    (2, 22, '2023-07-20', 25.00, 'pending'),
    (3, 23, '2024-01-10', 32.79, 'completed'),
    (4, 24, '2024-05-25', 18.00, 'shipped'),
    (5, 25, '2025-02-14', 42.30, 'completed'),
    (6, 22, '2026-08-30', 9.50, 'pending'),
    (7, 55, '2025-11-11', 67.00, 'cancelled'),
    (8, 66, '2026-01-01', 31.25, 'completed'),
    (9, 78, '2026-01-01', 31.25, 'completed');


SELECT 
    tableoid::regclass AS partition_name,
    count(*) AS records_count
FROM orders
GROUP BY tableoid::regclass;




