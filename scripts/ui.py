import duckdb

con = duckdb.connect("data_eng_dbt.duckdb")
con.sql("INSTALL ui FROM core_nightly")
con.sql("LOAD ui")
con.sql("CALL start_ui()")
input("UI ouverte sur http://localhost:4213 — appuie sur Entrée pour la fermer...")
con.close()