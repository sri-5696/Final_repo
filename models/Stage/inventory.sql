{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'inventory_id',
        on_schema_change = 'append_new_columns'
    )
}}
select *
from {{ source('HR','inventory') }}