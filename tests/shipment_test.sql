select * from {{ ref('shipments') }} 
where shipment_status <> 'DELIVERED'