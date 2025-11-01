-- ===================================================
-- SCHEMA DE BASE DE DONNEES - GESTION ETUDIANTS
-- Auteur: Freud GUEDOU
-- Date: Mars 2025
-- SGBD: PostgreSQL
-- ===================================================

-- Suppression des tables si elles existent déjà
DROP TABLE IF EXISTS notes CASCADE;
DROP TABLE IF EXISTS inscriptions CASCADE;
DROP TABLE IF EXISTS cours CASCADE;
DROP TABLE IF EXISTS etudiants CASCADE;

-- ===================================================
-- TABLE: etudiants
-- Description: Informations sur les étudiants
-- ===================================================
CREATE TABLE etudiants (
    id_etudiant SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    date_naissance DATE NOT NULL,
    date_inscription DATE DEFAULT CURRENT_DATE,
    niveau VARCHAR(50) CHECK (niveau IN ('Licence 1', 'Licence 2', 'Licence 3', 'Master 1', 'Master 2')),
    CONSTRAINT check_age CHECK (date_naissance < CURRENT_DATE)
);

-- ===================================================
-- TABLE: cours
-- Description: Catalogue des cours disponibles
-- ===================================================
CREATE TABLE cours (
    id_cours SERIAL PRIMARY KEY,
    code_cours VARCHAR(20) UNIQUE NOT NULL,
    nom_cours VARCHAR(200) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    departement VARCHAR(100) NOT NULL,
    semestre VARCHAR(20) CHECK (semestre IN ('S1', 'S2')),
    annee_academique VARCHAR(20) NOT NULL
);

-- ===================================================
-- TABLE: inscriptions
-- Description: Relation entre étudiants et cours
-- ===================================================
CREATE TABLE inscriptions (
    id_inscription SERIAL PRIMARY KEY,
    id_etudiant INT NOT NULL,
    id_cours INT NOT NULL,
    date_inscription DATE DEFAULT CURRENT_DATE,
    statut VARCHAR(50) DEFAULT 'Inscrit' CHECK (statut IN ('Inscrit', 'Abandon', 'Validé')),
    FOREIGN KEY (id_etudiant) REFERENCES etudiants(id_etudiant) ON DELETE CASCADE,
    FOREIGN KEY (id_cours) REFERENCES cours(id_cours) ON DELETE CASCADE,
    UNIQUE(id_etudiant, id_cours)
);

-- ===================================================
-- TABLE: notes
-- Description: Notes obtenues par les étudiants
-- ===================================================
CREATE TABLE notes (
    id_note SERIAL PRIMARY KEY,
    id_inscription INT NOT NULL,
    type_evaluation VARCHAR(50) CHECK (type_evaluation IN ('Contrôle Continu', 'Examen Final', 'Projet')),
    note DECIMAL(5,2) CHECK (note >= 0 AND note <= 20),
    coefficient DECIMAL(3,2) DEFAULT 1.00 CHECK (coefficient > 0),
    date_evaluation DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_inscription) REFERENCES inscriptions(id_inscription) ON DELETE CASCADE
);

-- ===================================================
-- INDEX pour améliorer les performances
-- ===================================================
CREATE INDEX idx_etudiants_email ON etudiants(email);
CREATE INDEX idx_inscriptions_etudiant ON inscriptions(id_etudiant);
CREATE INDEX idx_inscriptions_cours ON inscriptions(id_cours);
CREATE INDEX idx_notes_inscription ON notes(id_inscription);

-- ===================================================
-- COMMENTAIRES sur les tables
-- ===================================================
COMMENT ON TABLE etudiants IS 'Table contenant les informations des étudiants';
COMMENT ON TABLE cours IS 'Table contenant le catalogue des cours';
COMMENT ON TABLE inscriptions IS 'Table de liaison entre étudiants et cours';
COMMENT ON TABLE notes IS 'Table contenant les notes des étudiants';

-- Confirmation de création
SELECT 'Schema créé avec succès!' AS message;
