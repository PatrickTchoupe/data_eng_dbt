"""Restaure un client supprimé de raw.customer à partir du système source."""
import sys
import duckdb

custkey = int(sys.argv[1])

con = duckdb.connect("data_eng_dbt.duckdb")
con.execute("ATTACH 'tpch_source.duckdb' AS src (READ_ONLY)")

con.execute("""
    insert into raw.customer by name
    select *, now() as _loaded_at
    from src.main.customer c
    where c.c_custkey = ?
      and not exists (select 1 from raw.customer r where r.c_custkey = c.c_custkey)
""", [custkey])

n = con.execute("select count(*) from raw.customer where c_custkey = ?", [custkey]).fetchone()[0]
print(f"Client {custkey} présent dans raw.customer : {'oui' if n else 'non'}")
con.close()