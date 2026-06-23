{% snapshot supplier_changes %}

{{
config(
unique_key='supplier_id',
strategy='check',
check_cols=['supplier_name','country']
)
}}

select *
from {{ ref('suppliers') }}

{% endsnapshot %}