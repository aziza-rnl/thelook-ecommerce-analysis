-- Keluarkan order_id, status, num_of_item, created at dari tabel orders yang statusnya selain complete
SELECT
  order_id,
  status,
  num_of_item,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status <> 'Complete';

--query having
--Ambil total item di atas 50ribu
SELECT
  status,
  COUNT(*) AS total_orders,
  sum(num_of_item) AS total_items
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY status
HAVING sum(num_of_item) > 50000
ORDER BY total_orders DESC;

--Ambil total item>20000 dan status selain complete
SELECT
  status,
  COUNT(*) AS total_orders,
  sum(num_of_item) AS total_items
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status <> 'Complete'
GROUP BY status
HAVING sum(num_of_item) > 20000
ORDER BY total_orders DESC;