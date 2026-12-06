-- Grain : une ligne par ligne de commande

{{
    config(
        materialized = 'incremental',
        unique_key = 'order_item_key',
        incremental_strategy = 'merge'
    )
}}

select *
from {{ ref('int_order_items') }}

{% if is_incremental() %}
where _loaded_at > (select max(_loaded_at) - interval 3 day from {{ this }})
{% endif %}