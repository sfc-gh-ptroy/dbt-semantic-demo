
  create or replace   view DBT_SEMANTIC_DEMO.DEV.stg_sales
  
   as (
    SELECT
    DATE AS sale_date,
    REGION,
    PRODUCT_ID,
    UNITS_SOLD,
    SALES_AMOUNT
FROM DASH_DB_SI.RETAIL.sales
  );

