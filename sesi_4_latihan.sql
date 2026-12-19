-- tampilkan seluruh order dengan status complete atau shipped
SELECT
  -- DISTINCT
  status
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete', 'Shipped');

-- tampilkan order yang dibuat pada periode 1-31 januari 2026
SELECT
  *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2026-01-01' AND '2026-01-31';

-- tampilkan ringkasan jumlah order per status, hanya status dengan jumlah order lebih dari 1000 (gunakan having)
SELECT
  status,
  COUNT(*) AS jumlah_order
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY 1
HAVING jumlah_order > 1000;

-- tampilkan order yang belum dikirim (shipped_at) masih null
SELECT
  *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE shipped_at IS NULL;

--tampilkan order dengan total item (num_of_item) lebih dari 3 dan status bukan cancelled
SELECT
  status,
  SUM(num_of_item) as total_item
FROM bigquery-public-data.thelook_ecommerce.orders
where status <> 'Cancelled'
group by 1
having total_item > 3;