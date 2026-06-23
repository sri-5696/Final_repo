
{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'sales_item_id',
        on_schema_change = 'append_new_columns'
    )
}}
select *
from {{ source('HR','sales_order_items') }}