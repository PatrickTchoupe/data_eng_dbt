"""Simule des modifications de clients dans le système source (RAW)."""
import duckdb

con = duckdb.connect("data_eng_dbt.duckdb")

# Le client 1 change de segment
con.execute("""
    update raw.customer
    set c_mktsegment = 'MACHINERY', _loaded_at = now()
    where c_custkey = 1
""")

# Les clients 2 et 3 voient leur solde augmenter
con.execute("""
    update raw.customer
    set c_acctbal = c_acctbal + 1000, _loaded_at = now()
    where c_custkey in (2, 3)
""")

print("3 clients modifiés dans raw.customer")
con.close()