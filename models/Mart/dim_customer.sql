{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'customer_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
customer_id,
customer_name
from {{ ref('customers') }}