-- Query 1
SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- Query 2
SELECT
  id,
  gender,
  country,
  created_at
FROM bigquery-public-data.thelook_ecommerce.users
LIMIT 25;
