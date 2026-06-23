{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'shipment_id',
        on_schema_change = 'append_new_columns'
    )
}}
select *
from {{ source('HR','shipments') }}
where shipment_status = 'DELIVERED'