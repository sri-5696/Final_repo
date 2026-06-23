{{
   config(
      materialized='incremental',
      incremental_strategy='merge',
      unique_key='inventory_id'
    )
}}
with inventory as (
select *
from {{ source('HR','inventory') }}
) 
select * from inventory
{% if is_incremental() %}
where updated_at >(select max(updated_at)from {{ this }})
{% endif %}