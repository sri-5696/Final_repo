{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'sales_order_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
product_id,
sum(qty) total_qty,
sum(qty * unit_price) total_revenue
from {{ ref('fact_sales') }}
group by 1