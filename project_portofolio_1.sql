-- 1. Analisis Produk
-- Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk, kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20 produk pertama.
SELECT
  name,
  category,
  department,
  brand,
  round(retail_price,2) as retail_price
FROM bigquery-public-data.thelook_ecommerce.products
LIMIT 20;
--insight:
--1. Dari data sample kategori yang paling banyak adalah Accessories yaitu 11, diikuti kategori Swim yaitu 7, terakhir kategori Plus yaitu 2
--2. Produk dari departemen Women lebih banyak dari Men berdasarkan 20 data sample, yaitu departement Women 14 dan Men 6


-- 2. Identifikasi Produk Premium
-- Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu urutkan dari harga tertinggi ke terendah.
SELECT
  name,
  category,
  brand,
  retail_price
FROM bigquery-public-data.thelook_ecommerce.products
WHERE retail_price > 100
ORDER BY retail_price DESC;
--insight:
--1. Dari 4002 data yang memiliki harga retail lebih dari 100, terdapat 3 nama produk dengan harga retail tertinggi yaitu 999.0
--2. Dua dari harga retail tertinggi berasal dari merk Alpha Industries, kemudian dari brand Woolrich
--3. Dua kategori dari harga retail tertinggi adalah Outerwear & Coats, kemudian dari kategori Shorts

-- 3. Evaluasi Kategori Produk
-- Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk terbesar.
SELECT
  category,
  COUNT(*) AS jumlah_produk
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY category
ORDER BY 2 DESC;
--insight:
--1. Intimates merupakan kategori produk dengan jumlah produk terbanyak yaitu 2363
--2. Intimates merupakan satu-satunya kategori produk dengan jumlah produk di atas 2.000
--3. Clothing Sets merupakan kategori produk paling sedikit dan satu-satunya dengan jumlah produk di bawah 100

-- 4. Mengenal Pelanggan dan Pesanan
-- Tim CRM ingin melihat pelanggan yang melakukan pemesanan. Gabungkan tabel users dan orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama depan dan nama belakang pelanggan.
SELECT
  o.order_id,
  o.status,
  o.created_at,
  u.first_name,
  u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
  ON o.user_id = u.id;
--insight: 
-- Berdasarkan sample data, terdapat nama pelanggan dengan order berulang namum statusnya cancel. Contohnya Aaron Morales, dengan pesanan pada Januari 2026 dan Juni 2026 berstatus cancelled.

-- 5. Analisis Penjualan per Kategori
-- Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori. Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan order_items.sale_price sebagai nilai transaksi per item.
SELECT
  p.category,
  round(SUM(o2.sale_price), 2) AS total_penjualan
FROM bigquery-public-data.thelook_ecommerce.order_items o2
INNER JOIN bigquery-public-data.thelook_ecommerce.products p
  ON o2.product_id = p.id
GROUP BY p.category
ORDER BY 2 DESC;
--insight: 
--1. Outerwear & Coats merupakan kategori dengan total penjualan terbesar yaitu 1347413.53, diikuti Jeans dengan total penjualan 1249354.86
--2. Outerwear & Coats dan Jeans merupakan kategori dengan total penjualan di atas 1.000.000