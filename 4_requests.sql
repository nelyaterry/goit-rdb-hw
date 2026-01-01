USE hw3;

CREATE VIEW full_orders_view AS
SELECT
  od.id AS order_detail_id,
  od.quantity,
  o.id AS order_id,
  o.date AS order_date,
  c.name AS customer_name,
  e.employee_id,
  p.name AS product_name,
  cat.name AS category_name,
  sh.name AS shipper_name,
  s.name AS supplier_name
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id;

-- COUNT

SELECT COUNT(*) FROM full_orders_view;


-- filter employee_id > 3 and ≤ 10

SELECT *
FROM full_orders_view
WHERE employee_id > 3 AND employee_id <= 10;


-- GROUP BY + AVG + COUNT

SELECT
  category_name,
  COUNT(*) AS rows_count,
  AVG(quantity) AS avg_quantity
FROM full_orders_view
WHERE employee_id > 3 AND employee_id <= 10
GROUP BY category_name
HAVING AVG(quantity) > 21 -- Відфільтруйте рядки, де середня кількість товару більша за 21.
ORDER BY rows_count DESC -- Відсортуйте рядки за спаданням кількості рядків.
LIMIT 4 OFFSET 1; -- Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.


DROP VIEW full_orders_view;



