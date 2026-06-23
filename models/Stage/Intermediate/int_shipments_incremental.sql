{{
config(
materialized='incremental',
incremental_strategy='delete+insert',
unique_key='shipment_id'
)
}}

select *
from {{ source('HR','shipments') }}

{% if is_incremental() %}
where shipment_date >
(
select max(shipment_date)
from {{ this }}
)
{% endif %}