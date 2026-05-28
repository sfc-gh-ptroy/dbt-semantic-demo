SELECT
    DATE AS sale_date,
    REGION,
    PRODUCT_ID,
    UNITS_SOLD,
    SALES_AMOUNT
FROM {{ source('retail', 'sales') }}
