-- ===================================================
-- DONNEES D'EXEMPLE - GESTION ETUDIANTS
-- Auteur: Freud GUEDOU
-- Date: Mars 2025
-- ===================================================

-- ===================================================
-- INSERTION DES ETUDIANTS
-- ===================================================
INSERT INTO etudiants (nom, prenom, email, date_naissance, date_inscription, niveau) VALUES
('AHONOU', 'Marie', 'marie.ahonou@univ.bj', '2003-05-12', '2023-09-15', 'Licence 2'),
('KOSSOU', 'Jean', 'jean.kossou@univ.bj', '2002-08-23', '2022-09-12', 'Licence 3'),
('DOSSOU', 'Fatima', 'fatima.dossou@univ.bj', '2001-11-30', '2021-09-10', 'Master 1'),
('AZONHIHO', 'Patrick', 'patrick.azonhiho@univ.bj', '2004-02-17', '2024-09-16', 'Licence 1'),
('BEHANZIN', 'Sophie', 'sophie.behanzin@univ.bj', '2002-07-08', '2022-09-12', 'Licence 3'),
('TOUSSAINT', 'Marc', 'marc.toussaint@univ.bj', '2003-03-25', '2023-09-15', 'Licence 2'),
('AGBOTA', 'Rachel', 'rachel.agbota@univ.bj', '2001-09-14', '2021-09-10', 'Master 1'),
('HOUNGBO', 'David', 'david.houngbo@univ.bj', '2004-06-05', '2024-09-16', 'Licence 1'),
('SESSOU', 'Nadège', 'nadege.sessou@univ.bj', '2000-12-20', '2020-09-08', 'Master 2'),
('AKPLOGAN', 'Boris', 'boris.akplogan@univ.bj', '2003-04-18', '2023-09-15', 'Licence 2'),
('ZANNOU', 'Esther', 'esther.zannou@univ.bj', '2002-10-11', '2022-09-12', 'Licence 3'),
('GBENOU', 'Albert', 'albert.gbenou@univ.bj', '2004-01-28', '2024-09-16', 'Licence 1');

-- ===================================================
-- INSERTION DES COURS
-- ===================================================
INSERT INTO cours (code_cours, nom_cours, credits, departement, semestre, annee_academique) VALUES
('INFO101', 'Introduction à la Programmation', 6, 'Informatique', 'S1', '2024-2025'),
('INFO102', 'Bases de Données', 6, 'Informatique', 'S2', '2024-2025'),
('INFO201', 'Algorithmique Avancée', 6, 'Informatique', 'S1', '2024-2025'),
('INFO202', 'Développement Web', 5, 'Informatique', 'S2', '2024-2025'),
('MATH101', 'Mathématiques Discrètes', 5, 'Mathématiques', 'S1', '2024-2025'),
('MATH201', 'Statistiques', 6, 'Mathématiques', 'S1', '2024-2025'),
('INFO301', 'Intelligence Artificielle', 6, 'Informatique', 'S1', '2024-2025'),
('INFO302', 'Sécurité Informatique', 5, 'Informatique', 'S2', '2024-2025'),
('GEST201', 'Gestion de Projet', 4, 'Gestion', 'S2', '2024-2025'),
('GEST301', 'Business Intelligence', 5, 'Gestion', 'S1', '2024-2025');

-- ===================================================
-- INSCRIPTION DES ETUDIANTS AUX COURS
-- ===================================================
INSERT INTO inscriptions (id_etudiant, id_cours, date_inscription, statut) VALUES
-- Étudiants Licence 1
(4, 1, '2024-09-20', 'Inscrit'),
(4, 5, '2024-09-20', 'Inscrit'),
(8, 1, '2024-09-20', 'Inscrit'),
(8, 5, '2024-09-20', 'Inscrit'),
(12, 1, '2024-09-20', 'Inscrit'),

-- Étudiants Licence 2
(1, 2, '2024-09-20', 'Inscrit'),
(1, 3, '2024-09-20', 'Inscrit'),
(1, 6, '2024-09-20', 'Inscrit'),
(6, 2, '2024-09-20', 'Inscrit'),
(6, 3, '2024-09-20', 'Inscrit'),
(10, 2, '2024-09-20', 'Inscrit'),
(10, 4, '2024-09-20', 'Inscrit'),

-- Étudiants Licence 3
(2, 4, '2024-09-20', 'Validé'),
(2, 7, '2024-09-20', 'Inscrit'),
(2, 9, '2024-09-20', 'Inscrit'),
(5, 4, '2024-09-20', 'Inscrit'),
(5, 7, '2024-09-20', 'Inscrit'),
(11, 7, '2024-09-20', 'Inscrit'),
(11, 9, '2024-09-20', 'Inscrit'),

-- Étudiants Master 1
(3, 7, '2024-09-20', 'Inscrit'),
(3, 8, '2024-09-20', 'Inscrit'),
(3, 10, '2024-09-20', 'Inscrit'),
(7, 7, '2024-09-20', 'Inscrit'),
(7, 10, '2024-09-20', 'Inscrit'),

-- Étudiants Master 2
(9, 8, '2024-09-20', 'Inscrit'),
(9, 10, '2024-09-20', 'Inscrit');

-- ===================================================
-- INSERTION DES NOTES
-- ===================================================
INSERT INTO notes (id_inscription, type_evaluation, note, coefficient, date_evaluation) VALUES
-- Notes pour Introduction à la Programmation (cours 1)
(1, 'Contrôle Continu', 14.50, 0.40, '2024-11-10'),
(1, 'Examen Final', 16.00, 0.60, '2025-01-15'),
(3, 'Contrôle Continu', 12.00, 0.40, '2024-11-10'),
(3, 'Examen Final', 13.50, 0.60, '2025-01-15'),
(5, 'Contrôle Continu', 8.50, 0.40, '2024-11-10'),
(5, 'Examen Final', 9.00, 0.60, '2025-01-15'),

-- Notes pour Bases de Données (cours 2)
(6, 'Contrôle Continu', 15.00, 0.40, '2024-12-05'),
(6, 'Examen Final', 17.50, 0.60, '2025-02-10'),
(6, 'Projet', 18.00, 1.00, '2025-02-20'),
(9, 'Contrôle Continu', 11.00, 0.40, '2024-12-05'),
(9, 'Examen Final', 12.50, 0.60, '2025-02-10'),
(11, 'Contrôle Continu', 13.50, 0.40, '2024-12-05'),
(11, 'Examen Final', 14.00, 0.60, '2025-02-10'),

-- Notes pour Algorithmique Avancée (cours 3)
(7, 'Contrôle Continu', 16.00, 0.40, '2024-11-20'),
(7, 'Examen Final', 15.50, 0.60, '2025-01-20'),
(10, 'Contrôle Continu', 14.00, 0.40, '2024-11-20'),
(10, 'Examen Final', 13.00, 0.60, '2025-01-20'),

-- Notes pour Développement Web (cours 4)
(13, 'Projet', 18.50, 1.00, '2025-02-25'),
(13, 'Examen Final', 17.00, 0.60, '2025-02-15'),
(16, 'Contrôle Continu', 12.00, 0.40, '2024-12-10'),
(16, 'Projet', 14.50, 1.00, '2025-02-25'),
(12, 'Contrôle Continu', 10.00, 0.40, '2024-12-10'),
(12, 'Projet', 11.50, 1.00, '2025-02-25'),

-- Notes pour Intelligence Artificielle (cours 7)
(14, 'Contrôle Continu', 15.50, 0.40, '2024-11-25'),
(14, 'Examen Final', 16.00, 0.60, '2025-01-25'),
(17, 'Contrôle Continu', 13.00, 0.40, '2024-11-25'),
(17, 'Examen Final', 14.00, 0.60, '2025-01-25'),
(20, 'Contrôle Continu', 17.00, 0.40, '2024-11-25'),
(20, 'Examen Final', 18.50, 0.60, '2025-01-25'),
(22, 'Contrôle Continu', 16.50, 0.40, '2024-11-25'),
(22, 'Examen Final', 17.00, 0.60, '2025-01-25'),

-- Notes pour Business Intelligence (cours 10)
(21, 'Contrôle Continu', 14.00, 0.40, '2024-12-01'),
(21, 'Projet', 15.50, 1.00, '2025-02-28'),
(23, 'Contrôle Continu', 15.00, 0.40, '2024-12-01'),
(23, 'Projet', 16.00, 1.00, '2025-02-28'),
(25, 'Contrôle Continu', 13.50, 0.40, '2024-12-01'),
(25, 'Projet', 14.50, 1.00, '2025-02-28');

-- Confirmation d'insertion
SELECT 'Données insérées avec succès!' AS message;
SELECT COUNT(*) AS nb_etudiants FROM etudiants;
SELECT COUNT(*) AS nb_cours FROM cours;
SELECT COUNT(*) AS nb_inscriptions FROM inscriptions;
SELECT COUNT(*) AS nb_notes FROM notes;
