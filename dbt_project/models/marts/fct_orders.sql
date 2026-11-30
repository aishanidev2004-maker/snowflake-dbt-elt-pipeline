select
    order_id,
    customer_id,
    order_date,
    order_status,
    order_amount,
    source_file,
    loaded_at
from {{ ref('stg_orders') }}
