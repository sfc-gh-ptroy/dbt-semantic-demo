SELECT
    s.sale_date,
    s.region,
    p.product_name,
    p.category,
    s.units_sold,
    s.sales_amount
FROM {{ ref('stg_sales') }} s
JOIN {{ ref('stg_products') }} p ON s.product_id = p.product_id
