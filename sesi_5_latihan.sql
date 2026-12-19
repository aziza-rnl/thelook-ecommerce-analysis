SELECT
  o.order_id,
  u.first_name,
  u.last_name,
  o.status,
  CASE
    WHEN o.status = 'Complete' THEN 'Selesai'
    WHEN o.status = 'Shipped' THEN 'Dalam Pengiriman'
    WHEN o.status = 'Processing' THEN 'Diproses'
    WHEN o.status = 'Cancelled' THEN 'Dibatalkan'
    ELSE 'Lainnya'
    END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
  ON o.user_id = u.id;
