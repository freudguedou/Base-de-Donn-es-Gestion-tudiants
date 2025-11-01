# 📊 Résultats Attendus des Requêtes

Ce document présente des exemples de résultats que vous devriez obtenir après avoir exécuté les requêtes du fichier `queries.sql`. Utilisez-le pour vérifier que votre base de données fonctionne correctement.

---

## Requête 1: Liste des étudiants avec leur moyenne générale

**Résultat attendu (extrait):**

```
     nom      |  prenom  |  niveau   | moyenne_generale | nombre_cours
--------------+----------+-----------+------------------+--------------
 DOSSOU       | Fatima   | Master 1  |            17.75 |            2
 KOSSOU       | Jean     | Licence 3 |            17.75 |            1
 AHONOU       | Marie    | Licence 2 |            16.66 |            3
 ...
```

**Nombre de lignes:** Environ 8-10 lignes (étudiants ayant des notes)

---

## Requête 2: Top 5 des meilleurs étudiants

**Résultat attendu:**

```
    nom     |  prenom  |          email              | moyenne_generale
------------+----------+-----------------------------+------------------
 DOSSOU     | Fatima   | fatima.dossou@univ.bj       |            17.75
 KOSSOU     | Jean     | jean.kossou@univ.bj         |            17.75
 AHONOU     | Marie    | Licence 2                   |            16.66
 AGBOTA     | Rachel   | rachel.agbota@univ.bj       |            16.70
 ...
```

**Nombre de lignes:** Maximum 5 lignes

---

## Requête 3: Cours les plus populaires

**Résultat attendu (extrait):**

```
code_cours |         nom_cours              | departement  | nombre_inscrits | moyenne_cours
-----------+--------------------------------+--------------+-----------------+---------------
INFO301    | Intelligence Artificielle      | Informatique |               4 |         15.88
INFO102    | Bases de Données               | Informatique |               3 |         15.17
INFO101    | Introduction à la Programmation| Informatique |               3 |         12.25
...
```

**Nombre de lignes:** 7-10 cours

---

## Requête 4: Étudiants en difficulté (moyenne < 10)

**Résultat attendu:**

```
    nom     | prenom |          email          |  niveau   | moyenne_generale | nombre_evaluations
------------+--------+-------------------------+-----------+------------------+--------------------
 GBENOU     | Albert | albert.gbenou@univ.bj   | Licence 1 |             8.75 |                  2
```

**Nombre de lignes:** 1-2 étudiants (selon les données)

---

## Requête 5: Statistiques par département

**Résultat attendu:**

```
 departement   | nombre_cours | nombre_etudiants | moyenne_departement | total_credits
---------------+--------------+------------------+---------------------+---------------
 Informatique  |            6 |               10 |               15.24 |            34
 Gestion       |            2 |                4 |               14.75 |             9
 Mathématiques |            2 |                3 |               14.08 |            11
```

**Nombre de lignes:** 3 départements

---

## Requête 6: Détail des notes par étudiant et cours

**Résultat attendu (extrait):**

```
   nom    | prenom  | code_cours |         nom_cours          | type_evaluation  | note  |  mention
----------+---------+------------+----------------------------+------------------+-------+-------------
 AHONOU   | Marie   | INFO102    | Bases de Données           | Contrôle Continu | 15.00 | Bien
 AHONOU   | Marie   | INFO102    | Bases de Données           | Examen Final     | 17.50 | Très Bien
 AHONOU   | Marie   | INFO102    | Bases de Données           | Projet           | 18.00 | Très Bien
...
```

**Nombre de lignes:** 30-40 lignes (toutes les évaluations)

---

## Requête 9: Comparaison des performances par niveau

**Résultat attendu:**

```
   niveau   | nombre_etudiants | total_evaluations | moyenne_niveau | note_min | note_max
------------+------------------+-------------------+----------------+----------+----------
 Licence 1  |                3 |                 4 |          10.50 |     8.50 |    13.50
 Licence 2  |                3 |                16 |          14.41 |    10.00 |    18.00
 Licence 3  |                3 |                10 |          15.40 |    12.00 |    18.50
 Master 1   |                2 |                12 |          16.71 |    13.00 |    18.50
 Master 2   |                1 |                 4 |          14.50 |    13.50 |    16.00
```

**Nombre de lignes:** 5 niveaux

---

## Requête 10: Taux de réussite par cours

**Résultat attendu (extrait):**

```
code_cours |         nom_cours              | total_inscrits | nombre_reussis | taux_reussite
-----------+--------------------------------+----------------+----------------+---------------
INFO301    | Intelligence Artificielle      |              4 |              4 |        100.00
INFO102    | Bases de Données               |              3 |              3 |        100.00
INFO201    | Algorithmique Avancée          |              2 |              2 |        100.00
...
```

**Nombre de lignes:** 7-10 cours

---

## 🔍 Vérification Rapide

Pour vérifier que tout fonctionne, exécutez ces commandes dans psql :

```sql
-- Vérifier le nombre d'étudiants
SELECT COUNT(*) FROM etudiants;  -- Doit retourner: 12

-- Vérifier le nombre de cours
SELECT COUNT(*) FROM cours;  -- Doit retourner: 10

-- Vérifier le nombre d'inscriptions
SELECT COUNT(*) FROM inscriptions;  -- Doit retourner: 26

-- Vérifier le nombre de notes
SELECT COUNT(*) FROM notes;  -- Doit retourner: 38
```

Si les nombres correspondent, votre base de données est correctement configurée ! ✅

---

## 💡 Astuce

Si vos résultats diffèrent légèrement, c'est normal ! Les moyennes peuvent varier selon :
- Le nombre de décimales affichées
- L'ordre de tri (ORDER BY)
- Les arrondis effectués par PostgreSQL

L'important est que la structure et le type de données correspondent.

---

**Note:** Ces résultats sont basés sur les données fournies dans `data.sql`. Si vous ajoutez ou modifiez des données, les résultats changeront en conséquence.
