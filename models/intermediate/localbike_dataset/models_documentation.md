
{% docs customer_description %}

# Customer Analysis | Analyse des clients

**English:**

This model provides a customer-level overview of sales performance. It combines customer information with sales data to analyze purchasing behavior.

It includes:
- Customer information (first name, last name, city and state).
- Total number of orders and total sales.
- First and last order dates.
- Average basket value.
- Customer recency in days.

**Français :**

Ce modèle fournit une vue détaillée des performances commerciales au niveau des clients. Il combine les informations clients avec les données de ventes afin d'analyser leur comportement d'achat.

Il comprend :
- Les informations clients (prénom, nom, ville et État).
- Le nombre total de commandes et le chiffre d'affaires.
- La date de première et de dernière commande.
- Le panier moyen.
- La récence du client en jours.

{% enddocs %}


{% docs inventory_description %}

# Inventory Analysis | Analyse des stocks

**English:**

This model provides an overview of product inventory across stores. It combines stock information with product, brand, category and store details.

It includes:
- Store identification and name.
- Product identification and name.
- Brand and category information.
- Available stock quantity.
- Product list price.

**Français :**

Ce modèle fournit une vue d'ensemble des stocks de produits dans les différents magasins. Il enrichit les informations de stock avec les données relatives aux produits, aux marques, aux catégories et aux magasins.

Il comprend :
- L'identifiant et le nom du magasin.
- L'identifiant et le nom du produit.
- La marque et la catégorie du produit.
- La quantité disponible en stock.
- Le prix catalogue du produit.

{% enddocs %}


{% docs sales_description %}

# Sales Analysis | Analyse des ventes

**English:**

This model consolidates orders and order items to calculate sales performance. Only completed orders are included in the analysis.

It includes:
- Customer and store identification.
- Order date.
- Monthly, quarterly and yearly time dimensions.
- Total number of distinct orders.
- Total sales revenue, calculated using quantity, list price and discount.

**Français :**

Ce modèle consolide les commandes et les lignes de commande afin de calculer les performances commerciales. Seules les commandes ayant le statut « completed » sont prises en compte.

Il comprend :
- L'identification du client et du magasin.
- La date de commande.
- Les dimensions temporelles mensuelles, trimestrielles et annuelles.
- Le nombre total de commandes distinctes.
- Le chiffre d'affaires calculé à partir des quantités, des prix catalogue et des remises.

{% enddocs %}


{% docs monthly_sales_description %}

# Monthly Sales Analysis | Analyse des ventes mensuelles

**English:**

This model analyzes monthly sales performance by store. It provides key indicators to monitor revenue evolution and compare store performance.

It includes:
- Monthly total orders and sales.
- Previous month's sales.
- Average basket value.
- Monthly sales growth percentage.
- Monthly sales share percentage.
- Store ranking based on monthly revenue.

**Français :**

Ce modèle analyse les performances commerciales mensuelles de chaque magasin. Il fournit des indicateurs permettant de suivre l'évolution du chiffre d'affaires et de comparer les performances des magasins.

Il comprend :
- Le nombre total de commandes et les ventes mensuelles.
- Le chiffre d'affaires du mois précédent.
- Le panier moyen mensuel.
- Le taux de croissance mensuel des ventes.
- La part des ventes mensuelles.
- Le classement des magasins selon leur chiffre d'affaires mensuel.

{% enddocs %}


{% docs quarterly_sales_description %}

# Quarterly Sales Analysis | Analyse des ventes trimestrielles

**English:**

This model analyzes quarterly sales performance by store. It enables the monitoring of revenue trends and the comparison of store performance across quarters.

It includes:
- Quarterly total orders and sales.
- Previous quarter's sales.
- Average basket value.
- Quarterly sales growth percentage.
- Quarterly sales share percentage.
- Store ranking based on quarterly revenue.
- Year associated with each quarter.

**Français :**

Ce modèle analyse les performances commerciales trimestrielles de chaque magasin. Il permet de suivre les tendances du chiffre d'affaires et de comparer les performances entre les trimestres.

Il comprend :
- Le nombre total de commandes et les ventes trimestrielles.
- Le chiffre d'affaires du trimestre précédent.
- Le panier moyen trimestriel.
- Le taux de croissance trimestriel des ventes.
- La part des ventes trimestrielles.
- Le classement des magasins selon leur chiffre d'affaires trimestriel.
- L'année associée à chaque trimestre.

{% enddocs %}


{% docs yearly_sales_description %}

# Yearly Sales Analysis | Analyse des ventes annuelles

**English:**

This model analyzes yearly sales performance by store. It provides a high-level overview of annual revenue, growth and store performance.

It includes:
- Yearly total orders and sales.
- Previous year's sales.
- Average basket value.
- Yearly sales growth percentage.
- Yearly sales share percentage.
- Store ranking based on annual revenue.

**Français :**

Ce modèle analyse les performances commerciales annuelles de chaque magasin. Il fournit une vue globale du chiffre d'affaires annuel, de sa croissance et des performances des magasins.

Il comprend :
- Le nombre total de commandes et les ventes annuelles.
- Le chiffre d'affaires de l'année précédente.
- Le panier moyen annuel.
- Le taux de croissance annuel des ventes.
- La part des ventes annuelles.
- Le classement des magasins selon leur chiffre d'affaires annuel.

{% enddocs %}
