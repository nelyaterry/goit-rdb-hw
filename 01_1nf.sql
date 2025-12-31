DROP TABLE IF EXISTS orders_1nf;

CREATE TABLE orders_1nf (
  order_id INT NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  quantity INT NOT NULL,
  client_name VARCHAR(100) NOT NULL,
  client_address VARCHAR(255) NOT NULL,
  order_date DATE NOT NULL,
  PRIMARY KEY (order_id, product_name)
);


INSERT INTO orders_1nf VALUES
(101, 'Лептоп', 3, 'Мельник', 'Хрещатик 1', '2023-03-15'),
(101, 'Мишка', 2, 'Мельник', 'Хрещатик 1', '2023-03-15'),
(102, 'Принтер', 1, 'Шевченко', 'Басейна 2', '2023-03-16'),
(103, 'Мишка', 4, 'Коваленко', 'Комп’ютерна 3', '2023-03-17');