CREATE OR REPLACE TABLE `kimia_farma.tabel_analisa` AS
SELECT
  t.transaction_id,
  t.date,
  t.customer_name,
  p.product_name,
  p.price AS actual_price,
  t.discount_percentage,
  (p.price - (p.price * t.discount_percentage / 100)) AS nett_sales,
  k.branch_name,
  k.kota,
  k.provinsi,
  t.branch_id,
p.product_id,
k.rating AS rating_cabang,
t.rating AS rating_transaksi,
CASE
  WHEN p.price <= 50000 THEN 0.10
  WHEN p.price <= 100000 THEN 0.15
  WHEN p.price <= 300000 THEN 0.20
  WHEN p.price <= 500000 THEN 0.25
  ELSE 0.30
END AS persentase_gross_laba,

  (
  (p.price - (p.price * t.discount_percentage / 100)) *
  CASE
    WHEN p.price <= 50000 THEN 0.10
    WHEN p.price <= 100000 THEN 0.15
    WHEN p.price <= 300000 THEN 0.20
    WHEN p.price <= 500000 THEN 0.25
    ELSE 0.30
  END
) AS nett_profit


FROM `kimia_farma.transactions` t

LEFT JOIN `kimia_farma.product` p
  ON t.product_id = p.product_id

LEFT JOIN `kimia_farma.kantor_cabang` k
  ON t.branch_id = k.branch_id
