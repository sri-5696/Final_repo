{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'inventory_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
product_id,
count(*) stockout_events
from  {{ ref('fact_inventory') }}
where quantity_on_hand = 0
group by 1