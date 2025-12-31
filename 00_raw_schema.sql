DROP TABLE IF EXISTS orders_raw;

CREATE TABLE orders_raw (
  order_id INT,
  items TEXT,
  client_name TEXT,
  client_address TEXT,
  order_date DATE
);

SELECT * FROM orders_raw;
