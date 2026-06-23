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
customer_name,
city,
{{ encrypt_mail('customer_email') }} as customer_email
from {{ source('HR','customers') }}