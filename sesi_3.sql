-- Query 1 -- 1. COUNT
SELECT
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders;

-- gimana caranya mau ambil total order selama 2025
-- Latihan 1 cara 1
SELECT
  COUNT(*) AS total_orders,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31';

-- Latihan 1 cara 2
SELECT
  COUNT(*) AS total_orders,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at >= '2025-01-01' AND created_at <= '2025-12-31';

-- berapa banyak total order dan total item dari masing-masing gender selama tahun 2025
-- Latihan 2
SELECT
  gender,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY gender;

----berapa banyak total order dan total item dari masing-masing gender dan status selama tahun 2025
SELECT
  gender,
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
-- GROUP BY gender, status
GROUP BY 1, 2
ORDER BY 1 DESC;

-- urutan syntax WHERE -> GROUP BY -> ORDER BY -> LIMIT

-- mau ambil total order > 5000
SELECT
  status,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1
HAVING SUM(num_of_item) > 5000;

-- berapa banyak rata-rata item yang dibeli untuk setiap status selama tahun 2025
-- avg_total_item ambil 2 angka di belakang koma
SELECT
  status,
  gender,
  ROUND(AVG(num_of_item), 2) AS avg_total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1, 2;

-- contoh lain
SELECT
  status,
  gender,
  ROUND(AVG(num_of_item), 2) AS avg_total_item,
  AVG(ROUND(num_of_item, 2)) AS rata2_total_item,
  user_id
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1, 2, 5;

-- keluarin status, gender, total_item, rata-rata_item, nilai minimum item, dan nilai maksimum item dalam 1 query
SELECT
  status,
  gender,
  COUNT(num_of_item) AS total_item,
  ROUND(AVG(num_of_item), 2) AS avg_total_item,
  MIN(num_of_item) AS min_total_item,
  MAX(num_of_item) AS max_total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY 1, 2
HAVING total_item > 1000
ORDER BY
  1,
  2;  -- default order by jika tidak dipilih desc atau asc adalah asc (dari yang terkecil)

-- Berapa jumlah order dengan status Shipped? (Tabel: orders)
SELECT
  status,
  COUNT(DISTINCT order_id) AS total_order
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Shipped'
GROUP BY 1;

-- cek tabel products
SELECT
  *
FROM `bigquery-public-data.thelook_ecommerce.products`
LIMIT 10;

SELECT DISTINCT category
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- Untuk produk kategori Jeans, berapa rata-rata biaya (cost) dan rata-rata harga retailnya? Bulatkan 2 angka di belakang koma. (Tabel: products)
SELECT
  category,
  round(avg(cost), 2) AS avg_cost,
  round(avg(retail_price), 2) AS avg_retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category = 'Jeans'
GROUP BY 1;
