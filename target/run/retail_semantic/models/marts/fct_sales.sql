
  
    

        create or replace transient table DBT_SEMANTIC_DEMO.DEV.fct_sales
         as
        (SELECT
    s.sale_date,
    s.region,
    p.product_name,
    p.category,
    s.units_sold,
    s.sales_amount
FROM DBT_SEMANTIC_DEMO.DEV.stg_sales s
JOIN DBT_SEMANTIC_DEMO.DEV.stg_products p ON s.product_id = p.product_id
        );
      
  