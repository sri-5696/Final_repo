{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'sales_order_id',
        on_schema_change = 'append_new_columns',
        post_hook="delete from {{ this }} where customer_id='1'"
    )
}}
select *
from {{ source('HR','sales_orders') }}