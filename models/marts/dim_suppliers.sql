-- Grain : une ligne par fournisseur
with suppliers as ( 
    select * from {{ref('stg_tpch__suppliers')}}
),
nations as (
    select * from {{ref('stg_tpch__nations')}}
),
regions as (
    select * from {{ ref('stg_tpch__regions') }}
),

final as (
    select
        s.supplier_id,
        s.supplier_name,
        s.address,
        n.nation_name,
        r.region_name,
        s.phone_number,
        s.account_balance,
        s.comment
    from suppliers s
    left join nations n on s.nation_id = n.nation_id
    left join regions r on n.region_id = r.region_id
)
select * from final