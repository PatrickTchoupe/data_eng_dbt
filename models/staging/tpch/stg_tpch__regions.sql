with regions as (
    select * from {{ source('tpch', 'region') }}
),
final as (
    select
        r_regionkey as region_id,
        r_name      as region_name
    from regions
)
select * from final