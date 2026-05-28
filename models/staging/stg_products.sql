SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY
FROM {{ source('retail', 'products') }}
