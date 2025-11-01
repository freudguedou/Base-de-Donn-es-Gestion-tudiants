-- ===================================================
-- REQUETES COMPLEXES - GESTION ETUDIANTS
-- Auteur: Freud GUEDOU
-- Date: Mars 2025
-- Description: Exemples de requêtes avec jointures et agrégations
-- ===================================================

-- ===================================================
-- REQUETE 1: Liste des étudiants avec leur moyenne générale
-- Compétences: INNER JOIN, AVG(), GROUP BY, ORDER BY
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    e.niveau,
    ROUND(AVG(n.note), 2) AS moyenne_generale,
    COUNT(DISTINCT i.id_cours) AS nombre_cours
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom, e.niveau
ORDER BY moyenne_generale DESC;

-- ===================================================
-- REQUETE 2: Top 5 des meilleurs étudiants
-- Compétences: Sous-requête, LIMIT, agrégations
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    e.email,
    ROUND(AVG(n.note), 2) AS moyenne_generale
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom, e.email
HAVING AVG(n.note) >= 10
ORDER BY moyenne_generale DESC
LIMIT 5;

-- ===================================================
-- REQUETE 3: Cours les plus populaires avec statistiques
-- Compétences: Multiple JOIN, COUNT(), AVG()
-- ===================================================
SELECT 
    c.code_cours,
    c.nom_cours,
    c.departement,
    COUNT(DISTINCT i.id_etudiant) AS nombre_inscrits,
    ROUND(AVG(n.note), 2) AS moyenne_cours,
    MIN(n.note) AS note_min,
    MAX(n.note) AS note_max
FROM cours c
INNER JOIN inscriptions i ON c.id_cours = i.id_cours
LEFT JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY c.id_cours, c.code_cours, c.nom_cours, c.departement
HAVING COUNT(DISTINCT i.id_etudiant) > 0
ORDER BY nombre_inscrits DESC;

-- ===================================================
-- REQUETE 4: Étudiants en difficulté (moyenne < 10)
-- Compétences: HAVING, filtrage sur agrégations
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    e.email,
    e.niveau,
    ROUND(AVG(n.note), 2) AS moyenne_generale,
    COUNT(n.id_note) AS nombre_evaluations
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom, e.email, e.niveau
HAVING AVG(n.note) < 10
ORDER BY moyenne_generale ASC;

-- ===================================================
-- REQUETE 5: Statistiques par département
-- Compétences: GROUP BY, agrégations multiples
-- ===================================================
SELECT 
    c.departement,
    COUNT(DISTINCT c.id_cours) AS nombre_cours,
    COUNT(DISTINCT i.id_etudiant) AS nombre_etudiants,
    ROUND(AVG(n.note), 2) AS moyenne_departement,
    SUM(c.credits) AS total_credits
FROM cours c
LEFT JOIN inscriptions i ON c.id_cours = i.id_cours
LEFT JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY c.departement
ORDER BY moyenne_departement DESC;

-- ===================================================
-- REQUETE 6: Détail des notes par étudiant et cours
-- Compétences: Multiple JOIN, CASE WHEN
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    c.code_cours,
    c.nom_cours,
    n.type_evaluation,
    n.note,
    n.coefficient,
    CASE 
        WHEN n.note >= 16 THEN 'Très Bien'
        WHEN n.note >= 14 THEN 'Bien'
        WHEN n.note >= 12 THEN 'Assez Bien'
        WHEN n.note >= 10 THEN 'Passable'
        ELSE 'Insuffisant'
    END AS mention
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN cours c ON i.id_cours = c.id_cours
INNER JOIN notes n ON i.id_inscription = n.id_inscription
ORDER BY e.nom, c.code_cours, n.type_evaluation;

-- ===================================================
-- REQUETE 7: Moyenne pondérée par cours et étudiant
-- Compétences: SUM(), calculs avec coefficient
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    c.nom_cours,
    ROUND(SUM(n.note * n.coefficient) / SUM(n.coefficient), 2) AS moyenne_ponderee,
    COUNT(n.id_note) AS nombre_evaluations
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN cours c ON i.id_cours = c.id_cours
INNER JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom, c.id_cours, c.nom_cours
ORDER BY e.nom, c.nom_cours;

-- ===================================================
-- REQUETE 8: Étudiants sans notes
-- Compétences: LEFT JOIN, IS NULL
-- ===================================================
SELECT 
    e.nom,
    e.prenom,
    e.email,
    c.nom_cours,
    i.date_inscription
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
INNER JOIN cours c ON i.id_cours = c.id_cours
LEFT JOIN notes n ON i.id_inscription = n.id_inscription
WHERE n.id_note IS NULL
ORDER BY e.nom, c.nom_cours;

-- ===================================================
-- REQUETE 9: Comparaison des performances par niveau
-- Compétences: GROUP BY multiple, ORDER BY
-- ===================================================
SELECT 
    e.niveau,
    COUNT(DISTINCT e.id_etudiant) AS nombre_etudiants,
    COUNT(n.id_note) AS total_evaluations,
    ROUND(AVG(n.note), 2) AS moyenne_niveau,
    ROUND(MIN(n.note), 2) AS note_min,
    ROUND(MAX(n.note), 2) AS note_max
FROM etudiants e
INNER JOIN inscriptions i ON e.id_etudiant = i.id_etudiant
LEFT JOIN notes n ON i.id_inscription = n.id_inscription
GROUP BY e.niveau
ORDER BY 
    CASE e.niveau
        WHEN 'Licence 1' THEN 1
        WHEN 'Licence 2' THEN 2
        WHEN 'Licence 3' THEN 3
        WHEN 'Master 1' THEN 4
        WHEN 'Master 2' THEN 5
    END;

-- ===================================================
-- REQUETE 10: Taux de réussite par cours
-- Compétences: Sous-requête, calcul de pourcentage
-- ===================================================
SELECT 
    c.code_cours,
    c.nom_cours,
    COUNT(DISTINCT i.id_etudiant) AS total_inscrits,
    COUNT(DISTINCT CASE WHEN avg_notes.moyenne >= 10 THEN i.id_etudiant END) AS nombre_reussis,
    ROUND(
        (COUNT(DISTINCT CASE WHEN avg_notes.moyenne >= 10 THEN i.id_etudiant END) * 100.0) / 
        NULLIF(COUNT(DISTINCT i.id_etudiant), 0), 
        2
    ) AS taux_reussite
FROM cours c
INNER JOIN inscriptions i ON c.id_cours = i.id_cours
LEFT JOIN (
    SELECT 
        i.id_inscription,
        AVG(n.note) AS moyenne
    FROM inscriptions i
    INNER JOIN notes n ON i.id_inscription = n.id_inscription
    GROUP BY i.id_inscription
) avg_notes ON i.id_inscription = avg_notes.id_inscription
GROUP BY c.id_cours, c.code_cours, c.nom_cours
ORDER BY taux_reussite DESC;

-- ===================================================
-- FIN DES REQUETES
-- ===================================================
SELECT '--- Toutes les requêtes ont été exécutées avec succès! ---' AS resultat;
