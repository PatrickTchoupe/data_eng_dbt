-- Grain : une ligne par commande
{{
    config(
        materialized = 'incremental',
        unique_key = 'order_id',
        incremental_strategy = 'merge',
        on_schema_change = 'append_new_columns'
    )
}}

with orders as (
    select * from {{ ref('stg_tpch__orders') }}
),

order_items as (
    select *
    from {{ ref('int_order_items') }}

    {% if is_incremental() %}
    where _loaded_at > (
        select coalesce(max(existing._loaded_at), '1900-01-01'::timestamp)
        from {{ this }} as existing
    )
    {% endif %}
),

order_totals as (
    select
        order_id,
        count(*)             as item_count,
        sum(quantity)        as total_quantity,
        sum(gross_amount)    as gross_amount,
        sum(discount_amount) as discount_amount,
        sum(net_amount)      as net_amount,
        max(_loaded_at)      as _loaded_at
    from order_items
    group by order_id
),

final as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        o.order_priority,
        t.item_count,
        t.total_quantity,
        t.gross_amount,
        t.discount_amount,
        t.net_amount,
        t._loaded_at
    from orders o
    join order_totals t on o.order_id = t.order_id
)

select * from final