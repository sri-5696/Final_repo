{{
    config(
        materialized = 'table',
        database = 'HR',
        unique_key = 'PO_ID',
        on_schema_change = 'append_new_columns'
    )
}}
select
po.po_id,
po.supplier_id,
poi.product_id,
poi.qty_ordered,
poi.unit_price,
poi.qty_ordered * poi.unit_price amount
from {{ ref('purchase_orders') }} po
join {{ ref('purchase_order_items') }} poi
on po.po_id = poi.po_id