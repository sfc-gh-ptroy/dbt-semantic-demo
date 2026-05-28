
  create or replace   view DBT_SEMANTIC_DEMO.DEV.stg_products
  
   as (
    SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY
FROM DASH_DB_SI.RETAIL.products
  );

