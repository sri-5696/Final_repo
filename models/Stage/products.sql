{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'product_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
product_id,
product_name,
category_id,
unit_cost
from {{ source('HR','products') }}