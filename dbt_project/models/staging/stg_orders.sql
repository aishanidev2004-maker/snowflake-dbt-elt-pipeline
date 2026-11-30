with source as (

    select * from {{ source('raw', 'orders_incremental') }}

),

renamed as (

    select
        order_id,
        customer_id,
        order_date,
        upper(trim(order_status)) as order_status,
        order_amount,
        source_file,
        loaded_at
    from source
    where order_id is not null

)

select * from renamed
