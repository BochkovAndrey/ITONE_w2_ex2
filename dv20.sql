create schema if not exists week2_ex2;

--хабы
CREATE TABLE h_customer (
    customer_hash_key  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id        BIGINT NOT NULL,
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    UNIQUE (customer_id)
);

CREATE TABLE h_product (
    product_hash_key   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id         BIGINT NOT NULL,
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    UNIQUE (product_id)
);

CREATE TABLE h_order (
    order_hash_key     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id           BIGINT NOT NULL,
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    UNIQUE (order_id)
);

CREATE TABLE h_order_status (
    order_status_hash_key UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_status_code     VARCHAR(20) NOT NULL,
    load_date             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source         VARCHAR(50) NOT NULL,
    UNIQUE (order_status_code)
);


--сателиты
CREATE TABLE s_customer_details (
    customer_hash_key  UUID REFERENCES h_customer(customer_hash_key),
    full_name          VARCHAR(100),
    email              VARCHAR(100),
    phone              VARCHAR(20),
    address            TEXT,
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date           TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    PRIMARY KEY (customer_hash_key, load_date)
);

CREATE TABLE s_product_details (
    product_hash_key   UUID REFERENCES h_product(product_hash_key),
    product_name       VARCHAR(100) NOT NULL,
    category           VARCHAR(50),
    price              NUMERIC(18,2),
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date           TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    PRIMARY KEY (product_hash_key, load_date)
);

CREATE TABLE s_order_details (
    order_hash_key     UUID REFERENCES h_order(order_hash_key),
    total_amount       NUMERIC(18,2),
    order_currency     VARCHAR(3) DEFAULT 'RUR',
    discount           NUMERIC(18,2),
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date           TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    PRIMARY KEY (order_hash_key, load_date)
);

CREATE TABLE s_order_status_details (
    order_status_hash_key UUID REFERENCES h_order_status(order_status_hash_key),
    status_description    VARCHAR(100),
    is_final              BOOLEAN DEFAULT FALSE,
    load_date             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date              TIMESTAMP,
    record_source         VARCHAR(50) NOT NULL,
    PRIMARY KEY (order_status_hash_key, load_date)
);


--линки

CREATE TABLE l_order_customer (
    link_hash_key      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_hash_key     UUID NOT NULL REFERENCES h_order(order_hash_key),
    customer_hash_key  UUID NOT NULL REFERENCES h_customer(customer_hash_key),
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    UNIQUE (order_hash_key, customer_hash_key)
);

CREATE TABLE l_order_product (
    link_hash_key      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_hash_key     UUID NOT NULL REFERENCES h_order(order_hash_key),
    product_hash_key   UUID NOT NULL REFERENCES h_product(product_hash_key),
    quantity           INTEGER, 
    load_date          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source      VARCHAR(50) NOT NULL,
    UNIQUE (order_hash_key, product_hash_key)
);

CREATE TABLE l_order_order_status (
    link_hash_key          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_hash_key         UUID NOT NULL REFERENCES h_order(order_hash_key),
    order_status_hash_key  UUID NOT NULL REFERENCES h_order_status(order_status_hash_key),
    status_start_date      TIMESTAMP NOT NULL,
    load_date              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_source          VARCHAR(50) NOT NULL,
    UNIQUE (order_hash_key, order_status_hash_key, status_start_date)
);






