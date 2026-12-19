-- query case when category
SELECT
  order_id,
  status,
  CASE
    WHEN status = 'Complete' THEN 'Selesai'
    WHEN status = 'Shipped' THEN 'Dikirim'
    WHEN status = 'Processing' THEN 'Diproses'
    WHEN status = 'Cancelled' THEN 'Dibatalkan'
    WHEN status = 'Returned' THEN 'Dikembalikan'
    ELSE 'Status Lain'
    END AS status_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- Case when hanya untuk status complete dan shipped, sisanya status lain
SELECT
  -- order_id,
  DISTINCT
  status,
  CASE
    WHEN status = 'Complete' THEN 'Selesai'
    WHEN status = 'Shipped' THEN 'Dikirim'
    ELSE 'Status Lain'
    END AS status_category
FROM bigquery-public-data.thelook_ecommerce.orders;
-- LIMIT 10;

-- query case when numeric
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
    END AS item_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- query case when dengan AND
SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item >= 3 THEN 'Complete - Banyak Item'
    WHEN status = 'Complete' THEN 'Complete - Sedikit Item'
    ELSE 'Status lain'
    END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

--Untuk kondisi yang kedua dibuat WHEN status = ‘Complete’ AND num_of_item<3 THEN ‘Complete - Sedikit Item’
SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item < 3 THEN 'Complete - Sedikit Item'
    ELSE 'Status lain'
    END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;
-- Cek hasilnya dengan SELECT DISTINCT status, num_of_item, CASE WHEN … as order_category FROM …
SELECT
DISTINCT
  -- order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item < 3 THEN 'Complete - Sedikit Item'
    ELSE 'Status lain'
    END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders;
--LIMIT 10;

-- query case when dengan OR
SELECT
DISTINCT
  -- order_id,
  status,
  CASE
    WHEN status = 'Complete' 
    OR status = 'Shipped' THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' 
    OR status = 'Returned' THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
    END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders;
-- LIMIT 10;

--query inner join
SELECT 
o.order_id,
o.status,
o.created_at,
u.first_name,
u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u on o.user_id = u.id
limit 5;