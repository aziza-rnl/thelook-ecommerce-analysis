-- Query 1
SELECT
  *
FROM bigquery-public-data.thelook_ecommerce.users
LIMIT 20;

-- Query 2
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- Query 3
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
ORDER BY created_at DESC
LIMIT 10;

-- Query 4
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Complete'
LIMIT 10;

-- Query 5
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
-- WHERE LOWER(status)='complete'
WHERE UPPER(status) = 'COMPLETE'
ORDER BY created_at DESC
LIMIT 10;

-- 1. keluarkan order_id, status, created_at dari tabel order selain status complete.
-- cek isi tabel status
SELECT DISTINCT
  status
FROM bigquery-public-data.thelook_ecommerce.orders;

-- Latihan 1 cara 1
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status != 'Complete'
LIMIT 10;

-- Latihan 1 cara 2
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Cancelled', 'Processing', 'Returned', 'Shipped')
LIMIT 10;

-- Latihan 1 cara 3 muncul dua yang diinginkan saja
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Cancelled' OR status = 'Shipped'
LIMIT 10;

-- cek isi tabel status
SELECT DISTINCT
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders;

-- 2. keluarin order_id, status, created_at, dan num_of_item dengan kondisi status=Complete dan num_of_item>2
-- Latihan 2 cara 1
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
  status = 'Complete'
  AND num_of_item > 2
LIMIT 10;

-- 3. keluarin order_id, status, created_at dimana created_at dari januari 2025 sampai desember 2025 dan status=complete
-- Latihan 3 cara 1
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
  status = 'Complete'
  AND created_at BETWEEN '2025-01-01' AND '2025-12-31'
LIMIT 10;

-- Latihan 3 cara 2
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
  status = 'Complete'
  AND created_at >= '2025-01-01'
  AND created_at <= '2025-12-31'
-- AND created_at >= '2025-01-01' and created_at < '2026-01-31'
LIMIT 10;
