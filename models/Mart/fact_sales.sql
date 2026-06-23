{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'sales_order_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
so.sales_order_id,
so.customer_id,
soi.product_id,
soi.qty,
soi.unit_price
from {{ ref('sales_orders') }} so
join {{ ref('sales_order_items') }} soi
on so.sales_order_id = soi.sales_order_id