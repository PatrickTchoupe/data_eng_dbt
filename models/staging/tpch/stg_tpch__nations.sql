with nations as (
    select * from {{ source('tpch', 'nation') }}
),
final as (
    select
        n_nationkey as nation_id,
        n_name      as nation_name,
        n_regionkey as region_id
    from nations
)
select * from final