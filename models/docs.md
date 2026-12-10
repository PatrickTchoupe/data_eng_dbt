{% docs __overview__ %}
# Projet data_eng_dbt
Analytics des ventes d'un grossiste, à partir des données TPC-H.

- **staging** : nettoyage et renommage des sources
- **intermediate** : jointures et calculs préparatoires
- **marts** : dimensions et faits prêts pour l'analyse
{% enddocs %}

{% docs order_status %}
Statut de la commande dans le système source.

| Code | Signification |
|------|---------------|
| F    | Terminée (*fulfilled*) : toutes les lignes sont livrées |
| O    | Ouverte : aucune ligne livrée |
| P    | Partielle : certaines lignes seulement sont livrées |
{% enddocs %}

{% docs customer_id %}
Identifiant unique du client, issu de `c_custkey` dans le système source TPC-H.
{% enddocs %}

{% docs part_id %}
Identifiant unique d'une piece
{% enddocs %}