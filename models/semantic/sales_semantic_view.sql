{{
  config(
    materialized='ephemeral',
    tags=['semantic_view']
  )
}}

SELECT 1 AS placeholder
