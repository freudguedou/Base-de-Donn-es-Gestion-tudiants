# 📚 Système de Gestion d'Étudiants

**Auteur:** Freud GUEDOU  
**Date:** Mars 2025  
**Technologies:** SQL, PostgreSQL

## 📋 Description du Projet

Système de base de données relationnelle pour la gestion d'étudiants, leurs inscriptions aux cours et leurs notes. Ce projet démontre la modélisation de données, les relations entre tables et l'utilisation de requêtes SQL complexes.

## 🎯 Objectifs

- Concevoir un schéma relationnel normalisé
- Gérer les relations entre étudiants, cours et inscriptions
- Exécuter des requêtes avec jointures et agrégations
- Analyser les performances académiques

## 📊 Structure de la Base de Données

### Tables Principales

1. **etudiants** - Informations sur les étudiants
2. **cours** - Catalogue des cours disponibles
3. **inscriptions** - Relations étudiants-cours
4. **notes** - Évaluations et résultats

### Schéma Relationnel

```
etudiants (1) ----< (N) inscriptions (N) >---- (1) cours
                            |
                            | (1)
                            |
                           (N)
                          notes
```

## 🚀 Installation et Utilisation

### Prérequis

- PostgreSQL 12 ou supérieur
- Client PostgreSQL (psql, pgAdmin, etc.)

### Étapes d'Installation

1. **Cloner le dépôt**
```bash
git clone https://github.com/votre-username/gestion-etudiants.git
cd gestion-etudiants
```

2. **Créer la base de données**
```bash
psql -U postgres
CREATE DATABASE gestion_etudiants;
\c gestion_etudiants
```

3. **Exécuter le schéma**
```bash
psql -U postgres -d gestion_etudiants -f schema.sql
```

4. **Charger les données d'exemple**
```bash
psql -U postgres -d gestion_etudiants -f data.sql
```

5. **Tester les requêtes**
```bash
psql -U postgres -d gestion_etudiants -f queries.sql
```

## 📝 Requêtes Disponibles

Le fichier `queries.sql` contient des exemples de requêtes complexes :

- Liste des étudiants avec leurs moyennes
- Cours les plus populaires
- Étudiants en difficulté (moyenne < 10)
- Statistiques par département
- Top 5 des meilleurs étudiants

## 🛠️ Compétences Techniques Démontrées

- ✅ Modélisation relationnelle (3NF)
- ✅ Contraintes d'intégrité (PRIMARY KEY, FOREIGN KEY)
- ✅ Jointures (INNER JOIN, LEFT JOIN)
- ✅ Fonctions d'agrégation (AVG, COUNT, SUM)
- ✅ Groupement et filtrage (GROUP BY, HAVING)
- ✅ Sous-requêtes
- ✅ Clauses ORDER BY et LIMIT

## 📈 Évolutions Possibles

- Ajouter une table pour les départements
- Implémenter un système de crédits ECTS
- Créer des vues pour les statistiques
- Ajouter des triggers pour les validations
- Développer une interface web (Python/Flask)

## 📄 Licence

Ce projet est libre d'utilisation à des fins éducatives.

## 📧 Contact

Pour toute question sur ce projet, n'hésitez pas à ouvrir une issue sur GitHub.
