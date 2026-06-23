{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'inventory_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
inventory_id,
product_id,
warehouse_id,
quantity_on_hand
from {{ ref('inventory') }}