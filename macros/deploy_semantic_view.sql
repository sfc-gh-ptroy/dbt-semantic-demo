{% macro deploy_semantic_view() %}

  {% set target_database = target.database %}
  {% set target_schema = target.schema %}

  {% set sql %}
    CREATE OR REPLACE SEMANTIC VIEW {{ target_database }}.{{ target_schema }}.SALES_SEMANTIC_VIEW
      TABLES (
        fct_sales AS {{ target_database }}.{{ target_schema }}.FCT_SALES
      )
      FACTS (
        fct_sales.units_sold AS units_sold,
        fct_sales.sales_amount AS sales_amount
      )
      DIMENSIONS (
        fct_sales.sale_date AS sale_date,
        fct_sales.region AS region,
        fct_sales.product_name AS product_name,
        fct_sales.category AS category
      )
      METRICS (
        total_revenue AS SUM(fct_sales.sales_amount),
        total_units AS SUM(fct_sales.units_sold),
        avg_order_value AS AVG(fct_sales.sales_amount)
      )
      COMMENT = 'Retail sales semantic view for Cortex Analyst'
  {% endset %}

  {{ run_query(sql) }}
  {{ log("Semantic view deployed to " ~ target_database ~ "." ~ target_schema, info=True) }}

{% endmacro %}
