-- Grain : une ligne par version de client

with snapshot as (
    select * from {{ ref('snap_customers') }}
)

select
    dbt_scd_id                     as customer_version_key,
    c_custkey                      as customer_id,
    c_name                         as customer_name,
    c_mktsegment                   as market_segment,
    c_acctbal                      as account_balance,
    dbt_valid_from                 as valid_from,
    dbt_valid_to                   as valid_to,
    dbt_valid_to is null           as is_current
from snapshot