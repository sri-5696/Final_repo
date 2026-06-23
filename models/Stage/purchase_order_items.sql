{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'PO_ID',
        on_schema_change = 'append_new_columns'
    )
}}
select *
from {{ source('HR','purchase_order_items') }}