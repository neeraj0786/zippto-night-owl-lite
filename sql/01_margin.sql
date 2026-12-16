-- Margin = 22% of (GMV - discount) + delivery fee - rider cost - packaging.
CREATE OR REPLACE TABLE margin AS
SELECT o.*, 0.22 * (o.gmv - o.discount) + o.delivery_fee AS net_revenue, c.rider_cost_per_order AS rider_cost, 7.0 AS packaging_cost, 0.0 AS store_cost
FROM delivered o JOIN cost_rider c ON c.hour = o.hour_ist WHERE o.post_launch;
CREATE OR REPLACE TABLE margin AS SELECT *, net_revenue - rider_cost - packaging_cost AS cm FROM margin;
CREATE OR REPLACE TABLE idle AS SELECT 0.0 AS idle_cost;
