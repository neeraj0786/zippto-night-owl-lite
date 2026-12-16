-- Cleaning: remove duplicates, fix city names, drop refunds and test orders.
CREATE OR REPLACE TABLE raw_orders AS SELECT * FROM read_csv_auto('data/orders.csv', all_varchar=true);
CREATE OR REPLACE TABLE dedup AS SELECT DISTINCT * FROM raw_orders;
CREATE OR REPLACE TABLE norm AS
SELECT order_id, customer_id, store_id, rider_id,
  CASE WHEN city = 'Bangalore' THEN 'Bengaluru' WHEN city = 'Bombay' THEN 'Mumbai' WHEN city = 'Gurgaon' THEN 'Gurugram' ELSE city END AS city,
  CAST(replace(replace(created_at, 'T', ' '), 'Z', '') AS TIMESTAMP) AS ts_ist,
  source_system, status, CAST(gmv AS DOUBLE) gmv, CAST(discount AS DOUBLE) discount,
  CAST(delivery_fee AS DOUBLE) delivery_fee, promo_code, CAST(promised_minutes AS INT) promised_minutes,
  TRY_CAST(delivered_minutes AS DOUBLE) delivered_minutes, is_test
FROM dedup;
CREATE OR REPLACE TABLE orders AS
SELECT n.*, 0.0 AS refund_amount, hour(n.ts_ist) AS hour_ist,
  CASE WHEN hour(n.ts_ist) < 4 THEN 'night (00-04)' WHEN hour(n.ts_ist) < 6 THEN 'early (04-06)' ELSE 'day (06-24)' END AS hour_band,
  1 + date_diff('day', DATE '2026-08-03', CAST(n.ts_ist AS DATE)) // 7 AS week,
  n.ts_ist >= TIMESTAMP '2026-09-28 00:00:00' AS post_launch
FROM norm n WHERE n.status <> 'REFUNDED' AND n.is_test <> 'true';
CREATE OR REPLACE TABLE delivered AS SELECT * FROM orders WHERE status = 'DELIVERED';
CREATE OR REPLACE TABLE cost_rider AS SELECT * FROM read_csv_auto('data/cost_rider_by_hour.csv');
CREATE OR REPLACE TABLE stores AS SELECT * FROM read_csv_auto('data/stores.csv');
CREATE OR REPLACE TABLE exp AS SELECT * FROM read_csv_auto('data/experiment_assignment.csv');
