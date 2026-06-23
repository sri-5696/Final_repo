{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'supplier_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
supplier_id,
supplier_name,
country
from {{ ref('suppliers') }}