{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'warehouse_id',
        on_schema_change = 'append_new_columns'
    )
}}
select *
from {{ ref('warehouse_master') }}