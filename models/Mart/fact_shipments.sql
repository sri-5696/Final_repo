{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'shipment_id',
        on_schema_change = 'append_new_columns'
    )
}}
select
shipment_id,
product_id,
warehouse_id,
delivery_date
from {{ ref('shipments') }}