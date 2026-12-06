# Lab 2 - Gestion d'une bibliothèque

## Objectif

Ce lab consiste à créer une base de données MySQL pour gérer les auteurs, les ouvrages, les abonnés et les emprunts d'une bibliothèque.

## Environnement de travail

- MySQL Shell
- MySQL Server 8.0
- Visual Studio Code
- Git et GitHub

## Étapes du lab

1. Identification des entités et des relations.
2. Normalisation de la base de données.
3. Réalisation du diagramme ER.
4. Création de la base bibliotheque.
5. Création des quatre tables.
6. Ajout des données de test.
7. Création des index et des triggers.
8. Vérification des contraintes d'intégrité.

## Fichiers

- lab2_schema.sql : création du schéma.
- lab2_data.sql : insertion des données.
- lab2_tests.sql : vérification des contraintes.
- diagramme_ER.png : représentation des relations.
- screenshots : captures des résultats.

## Résultats des tests

- Email dupliqué : [résultat observé]
- Dates incohérentes : [résultat observé]
- Emprunt d'un livre indisponible : [résultat observé]
- Retour d'un livre : [résultat observé]

## Conclusion
Au cours de ce laboratoire, vous avez :

Analyser un besoin métier et identifier les entités, attributs et règles de gestion.
Appliquer les trois premières formes normales pour garantir un modèle sans redondance.
Modéliser le schéma à l’aide d’un diagramme ER clair.
Créer une base MySQL, choisir le moteur InnoDB et définir des types de données adaptés.
Implémenter les tables auteur, ouvrage, abonne et emprunt avec des contraintes d’intégrité (PK, FK, UNIQUE, CHECK).
Ajouter des index pour optimiser les requêtes fréquentes.
Écrire des triggers afin d’automatiser la mise à jour de la disponibilité des ouvrages.
Tester la cohérence du schéma en simulant des scénarios d’erreurs.