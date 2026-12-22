{% docs customer_performance_description %}
**Customer Performance | Performance des clients**
**English:**

This model provides an overview of customer sales performance. It combines customer information with sales indicators to evaluate purchasing activity and customer contribution to revenue.

It includes:
- Customer information (first name, last name, city and state).
- Total number of orders and total sales.
- Average basket value.
- First and last order dates.
- Customer recency in days.
- Customer rankings by total sales and number of orders.
- Customer share of total sales.
- Customer purchase status (No Purchase or Purchasing Customer).
**Français :**

Ce modèle fournit une vue d'ensemble des performances commerciales des clients. Il combine les informations clients avec des indicateurs de vente afin d'évaluer leur activité d'achat et leur contribution au chiffre d'affaires.

Il comprend :
- Les informations clients (prénom, nom, ville et État).
- Le nombre total de commandes et le chiffre d'affaires total.
- Le panier moyen.
- La date de première et de dernière commande.
- La récence du client en jours.
- Le classement des clients selon leur chiffre d'affaires et leur nombre de commandes.
- La part du client dans le chiffre d'affaires total.
- Le statut d'achat du client (No Purchase ou Purchasing Customer).
{% enddocs %}

{% docs customer_segmentation_description %}
**Customer Segmentation | Segmentation des clients**
**English:**

This model segments customers using the RFM method (Recency, Frequency and Monetary value). It assigns scores to customers based on their purchase recency, order frequency and total sales, then uses these scores to define customer segments.

It includes:
- Customer information and sales indicators.
- Recency, frequency and monetary scores, calculated using quintiles from 1 to 5.
- A combined RFM score.
- Customer segments such as Champions, Loyal Customers, New Customers, Potential Loyalists, At Risk - High Value, Need Attention, Hibernating and Promising.
- A No Purchase segment for customers with no completed purchases.
**Français :**

Ce modèle segmente les clients à l'aide de la méthode RFM (Récence, Fréquence et Montant). Il attribue des scores aux clients selon la récence de leurs achats, la fréquence de leurs commandes et leur chiffre d'affaires, puis utilise ces scores pour définir des segments de clientèle.

Il comprend :
- Les informations clients et les indicateurs de vente.
- Les scores de récence, de fréquence et de montant, calculés en quintiles de 1 à 5.
- Un score RFM combiné.
- Des segments clients tels que Champions, Loyal Customers, New Customers, Potential Loyalists, At Risk - High Value, Need Attention, Hibernating et Promising.
- Un segment No Purchase pour les clients n'ayant effectué aucun achat terminé.
{% enddocs %}

{% docs inventory_performance_description %}
**Inventory Performance | Performance des stocks**
**English:**

This model analyzes inventory by store and product. It enriches stock quantities with product, brand, category and store information, then calculates stock valuation and rankings.

It includes:
- Store identification and name.
- Product identification and name.
- Brand and category information.
- Available stock quantity and product list price.
- Estimated stock value, calculated from stock quantity and list price.
- Stock quantity rankings within each store and across all stores.
- Each product's share of total stock value, globally and within its store.
**Français :**

Ce modèle analyse les stocks par magasin et par produit. Il enrichit les quantités en stock avec les informations relatives aux produits, aux marques, aux catégories et aux magasins, puis calcule la valorisation et les classements des stocks.

Il comprend :
- L'identifiant et le nom du magasin.
- L'identifiant et le nom du produit.
- La marque et la catégorie du produit.
- La quantité disponible en stock et le prix catalogue du produit.
- La valeur estimée du stock, calculée à partir de la quantité en stock et du prix catalogue.
- Le classement des quantités en stock au sein de chaque magasin et tous magasins confondus.
- La part de chaque produit dans la valeur totale du stock, globalement et au sein de son magasin.
{% enddocs %}

{% docs product_performance_description %}
**Product Performance | Performance des produits**
**English:**

This model analyzes product sales performance using completed orders only. It combines product, brand and category information with sales indicators to identify top-performing products and products that may require attention.

It includes:
- Product identification and name.
- Brand and category information.
- Total quantity sold.
- Total net sales after discounts.
- Average net selling price per unit.
- Product rankings by sales, from highest to lowest and lowest to highest.
- Brand and category shares of total product sales.
- Identification of products with a high average net price and low sales quantity.
- Product segments: Top 10, Bottom 10, Pricey Slow Seller and Regular Product.
**Français :**

Ce modèle analyse les performances commerciales des produits en prenant uniquement en compte les commandes terminées. Il combine les informations sur les produits, les marques et les catégories avec des indicateurs de vente afin d'identifier les produits les plus performants et ceux qui nécessitent une attention particulière.

Il comprend :
- L'identifiant et le nom du produit.
- La marque et la catégorie du produit.
- La quantité totale vendue.
- Le chiffre d'affaires net après remises.
- Le prix de vente net moyen par unité.
- Le classement des produits selon leur chiffre d'affaires, du plus élevé au plus faible et inversement.
- La part des marques et des catégories dans le chiffre d'affaires total des produits.
- L'identification des produits présentant un prix moyen élevé et une faible quantité vendue.
- Les segments de produits : Top 10, Bottom 10, Pricey Slow Seller et Regular Product.
{% enddocs %}

{% docs store_performance_description %}
**Store Performance | Performance des magasins**
**English:**

This model combines monthly, quarterly and yearly sales performance into a single view by store. It provides consistent indicators to monitor sales trends and compare store performance across different time periods.

It includes:
- Period type (month, quarter or year) and period value.
- Store identification and name.
- Total number of orders and total sales.
- Previous period's sales.
- Average basket value.
- Sales growth percentage compared with the previous period.
- Store share of sales for the corresponding period.
- Store ranking based on sales for the corresponding period.
**Français :**

Ce modèle regroupe les performances commerciales mensuelles, trimestrielles et annuelles dans une vue unique par magasin. Il fournit des indicateurs homogènes pour suivre les tendances des ventes et comparer les performances des magasins sur différentes périodes.

Il comprend :
- Le type de période (mois, trimestre ou année) et sa valeur.
- L'identifiant et le nom du magasin.
- Le nombre total de commandes et le chiffre d'affaires total.
- Le chiffre d'affaires de la période précédente.
- Le panier moyen.
- Le taux de croissance des ventes par rapport à la période précédente.
- La part du magasin dans les ventes de la période correspondante.
- Le classement des magasins selon leur chiffre d'affaires sur la période correspondante.
{% enddocs %}