{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'PO_ID',
        on_schema_change = 'append_new_columns'
    )
}}
select
supplier_id,
qty_ordered,
sum(amount) total_amount                
from {{ ref('fact_purchase_orders') }}
group by 1,2