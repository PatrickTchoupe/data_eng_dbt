import pandas as pd


def model(dbt, session):
    dbt.config(materialized="table")

    # Relation DuckDB → DataFrame pandas
    orders = dbt.ref("fct_orders").df()

    per_customer = (
        orders.groupby("customer_id", as_index=False)
              .agg(nb_orders=("order_id", "count"),
                   total_net=("net_amount", "sum"))
    )

    per_customer["value_segment"] = pd.qcut(
        per_customer["total_net"],
        q=4,
        labels=["bronze", "argent", "or", "platine"],
    ).astype(str)

    return per_customer