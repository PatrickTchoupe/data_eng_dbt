-- Grain : une ligne par produit

with parts as (
    select * from {{ ref('stg_tpch__parts') }}
),
final as (
    select
        part_id,
        part_name,
        manufacturer,
        brand,
        part_type,
        part_size,
        container,
        null as test_col,
        retail_price
    from parts
)
select * from final