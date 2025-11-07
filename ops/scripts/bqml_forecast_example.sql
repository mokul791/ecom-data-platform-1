CREATE OR REPLACE MODEL `ml.sku_demand_forecast`
OPTIONS(MODEL_TYPE='ARIMA_PLUS') AS
SELECT date, demand FROM `silver.fact_demand`;
